import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screens 13 & 14: Memory Layers & Add Memory modal.
/// Shows Approved community memories only; new submissions require moderation.
class MemoryLayersScreen extends ConsumerWidget {
  const MemoryLayersScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bundleAsync = ref.watch(placeBundleProvider(slug));

    return Scaffold(
      appBar: AppBar(title: const Text('Memory Layers')),
      floatingActionButton: bundleAsync.whenOrNull(
        data: (bundle) => FloatingActionButton.extended(
          backgroundColor: AppColors.electricViolet,
          foregroundColor: Colors.white,
          onPressed: () => _openAddMemorySheet(context, ref, bundle.place),
          icon: const Icon(Icons.add_comment_outlined),
          label: const Text('Add Memory'),
        ),
      ),
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) {
            final memories = bundle.approvedMemories;
            if (memories.isEmpty) {
              return StatePanel(
                icon: Icons.forum_outlined,
                accentColor: AppColors.electricViolet,
                title: 'No approved memories yet',
                message:
                    'Be the first to share a personal recollection of ${bundle.place.name}. New entries are reviewed before publication.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              itemCount: memories.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final m = memories[i];
                return GlassSurface(
                  borderColor: AppColors.electricViolet.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          StatusBadgeChip(
                            label: HeritageLabels.verificationText(
                              m.verificationLabel,
                            ),
                            color: AppColors.layerMemories,
                            compact: true,
                          ),
                          if (m.isSampleData)
                            const StatusBadgeChip(
                              label: 'Sample seed data',
                              color: AppColors.statusNeedsAttention,
                              compact: true,
                            ),
                          if (m.approximateYear != null)
                            StatusBadgeChip(
                              label: m.approximateYear!,
                              color: AppColors.antiqueGold,
                              compact: true,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        m.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '— ${m.displayAuthor}',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          TextButton(
                            onPressed: () async {
                              try {
                                await ref
                                    .read(contentRepoProvider)
                                    .reportMemory(
                                      m.id!,
                                      'Needs moderator review',
                                    );
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Memory flagged for moderation.',
                                      ),
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(formatApiError(e))),
                                  );
                                }
                              }
                            },
                            child: const Text('Report'),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.electricViolet),
          ),
          error: (err, _) => StatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Memories unavailable',
            message: formatApiError(err),
          ),
        ),
      ),
    );
  }

  Future<void> _openAddMemorySheet(
    BuildContext context,
    WidgetRef ref,
    Place place,
  ) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddMemorySheet(place: place, hostContext: context),
    );
  }
}

class _AddMemorySheet extends ConsumerStatefulWidget {
  const _AddMemorySheet({required this.place, required this.hostContext});

  final Place place;
  final BuildContext hostContext;

  @override
  ConsumerState<_AddMemorySheet> createState() => _AddMemorySheetState();
}

class _AddMemorySheetState extends ConsumerState<_AddMemorySheet> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _yearCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  var _pref = AttributionPreference.publicName;
  bool _submitting = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _yearCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_titleCtrl.text.trim().length < 3 ||
        _descCtrl.text.trim().length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a title (3+ chars) and recollection (10+ chars).',
          ),
        ),
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref
          .read(contentRepoProvider)
          .submitMemory(
            placeId: widget.place.id!,
            title: _titleCtrl.text.trim(),
            description: _descCtrl.text.trim(),
            approximateYear: _yearCtrl.text.trim(),
            attributionPreference: _pref,
            displayName: _nameCtrl.text.trim(),
          );
      if (mounted) {
        Navigator.of(context).pop();
        if (widget.hostContext.mounted) {
          ScaffoldMessenger.of(widget.hostContext).showSnackBar(
            const SnackBar(
              content: Text('Memory submitted and queued for moderation.'),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(formatApiError(e))));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: GlassSurface(
        enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
        blurSigma: 18,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.lg),
        ),
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Share a Memory — ${widget.place.name}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                'All submissions remain hidden until approved by a moderator.',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Memory title'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _yearCtrl,
                decoration: const InputDecoration(
                  labelText: 'Approximate year (optional)',
                  hintText: 'e.g. 1980s',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Your recollection',
                ),
              ),
              const SizedBox(height: 10),
              SegmentedButton<AttributionPreference>(
                segments: const [
                  ButtonSegment(
                    value: AttributionPreference.publicName,
                    label: Text('Public name'),
                  ),
                  ButtonSegment(
                    value: AttributionPreference.anonymous,
                    label: Text('Anonymous'),
                  ),
                ],
                selected: {_pref},
                onSelectionChanged: (s) => setState(() => _pref = s.first),
              ),
              if (_pref == AttributionPreference.publicName) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(labelText: 'Display name'),
                ),
              ],
              const SizedBox(height: 14),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.electricViolet,
                  foregroundColor: Colors.white,
                ),
                onPressed: _submitting ? null : _submit,
                child: Text(
                  _submitting ? 'Submitting…' : 'Submit for Moderation',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
