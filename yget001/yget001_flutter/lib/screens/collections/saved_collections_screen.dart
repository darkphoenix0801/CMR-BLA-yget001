import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 22: Saved Collections — User's saved monuments, stories, and assets.
class SavedCollectionsScreen extends ConsumerStatefulWidget {
  const SavedCollectionsScreen({super.key});

  @override
  ConsumerState<SavedCollectionsScreen> createState() =>
      _SavedCollectionsScreenState();
}

class _SavedCollectionsScreenState
    extends ConsumerState<SavedCollectionsScreen> {
  Future<List<dynamic>>? _dataFuture;
  int? _cachedAuthVersion;

  void _refresh() {
    final repo = ref.read(journeyRepoProvider);
    setState(() {
      _dataFuture = Future.wait([repo.getMyCollections(), repo.getMySaved()]);
    });
  }

  Future<void> _createCollection() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _NewCollectionDialog(),
    );
    if (name == null || name.isEmpty) return;
    try {
      await ref.read(journeyRepoProvider).createCollection(name, '');
      if (mounted) _refresh();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(formatApiError(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.read(journeyRepoProvider);
    final authVersion = ref.watch(authVersionProvider);
    if (_dataFuture == null || _cachedAuthVersion != authVersion) {
      _cachedAuthVersion = authVersion;
      _dataFuture = Future.wait([repo.getMyCollections(), repo.getMySaved()]);
    }
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: FutureBuilder(
          future: _dataFuture,
          builder: (context, snap) {
            if (snap.hasError) {
              return StatePanel(
                icon: Icons.bookmarks_outlined,
                title: 'Sign in to view Saved Collections',
                message: formatApiError(snap.error!),
                actionLabel: 'Open Profile',
                onAction: () => context.push('/profile'),
              );
            }
            if (!snap.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.antiqueGold),
              );
            }
            final collections = snap.data![0] as List;
            final saved = snap.data![1] as List;
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Saved',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    IconButton.filledTonal(
                      tooltip: 'New collection',
                      onPressed: _createCollection,
                      icon: const Icon(Icons.create_new_folder_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Collections (${collections.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (collections.isEmpty)
                  GlassSurface(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      'Create a collection to organize places and stories.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                else
                  ...collections.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GlassSurface(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.folder_outlined,
                              color: AppColors.antiqueGold,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                c.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                Text(
                  'Saved Discoveries (${saved.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (saved.isEmpty)
                  GlassSurface(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      'Tap the bookmark icon on any monument to save it here.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                else
                  ...saved.map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GlassSurface(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.bookmark_rounded,
                              color: AppColors.antiqueGold,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${s.targetType.name} #${s.targetId}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                try {
                                  await repo.removeSaved(s.id!);
                                  if (mounted) _refresh();
                                } catch (e) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(formatApiError(e)),
                                      ),
                                    );
                                  }
                                }
                              },
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NewCollectionDialog extends StatefulWidget {
  const _NewCollectionDialog();

  @override
  State<_NewCollectionDialog> createState() => _NewCollectionDialogState();
}

class _NewCollectionDialogState extends State<_NewCollectionDialog> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.obsidian,
      title: const Text('New Collection'),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (v) => Navigator.pop(context, v.trim()),
        decoration: const InputDecoration(
          hintText: 'e.g. Weekend Heritage Walk',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _ctrl.text.trim()),
          child: const Text('Create'),
        ),
      ],
    );
  }
}
