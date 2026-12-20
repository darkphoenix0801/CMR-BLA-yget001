import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 11: Story Vault — Filterable narratives across categories.
class StoryVaultScreen extends ConsumerStatefulWidget {
  const StoryVaultScreen({super.key});

  @override
  ConsumerState<StoryVaultScreen> createState() => _StoryVaultScreenState();
}

class _StoryVaultScreenState extends ConsumerState<StoryVaultScreen> {
  StoryCategory? _selected;

  @override
  Widget build(BuildContext context) {
    final storiesAsync = ref.watch(storiesProvider(_selected));
    return Scaffold(
      appBar: AppBar(title: const Text('Story Vault')),
      body: AmbientBackdrop(
        child: Column(
          children: [
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _selected == null,
                      onSelected: (_) => setState(() => _selected = null),
                    ),
                  ),
                  ...StoryCategory.values.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(HeritageLabels.storyCategoryText(cat)),
                        selected: _selected == cat,
                        onSelected: (_) => setState(() => _selected = cat),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: storiesAsync.when(
                data: (page) {
                  if (page.items.isEmpty) {
                    return const StatePanel(
                      icon: Icons.auto_stories_outlined,
                      title: 'No stories in this category',
                      message:
                          'Switch back to All to read all verified narratives.',
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: page.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final s = page.items[i];
                      return GlassSurface(
                        onTap: () => context.push('/story/${s.id}'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeritageImage(
                              url: s.heroImageUrl,
                              height: 150,
                              width: double.infinity,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(AppRadii.md),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 8,
                                    children: [
                                      StatusBadgeChip(
                                        label: HeritageLabels.storyCategoryText(
                                          s.category,
                                        ),
                                        color: AppColors.layerStories,
                                        compact: true,
                                      ),
                                      StatusBadgeChip(
                                        label: '${s.readTimeMinutes} min read',
                                        color: AppColors.textMuted,
                                        compact: true,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    s.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    s.summary,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.antiqueGold,
                  ),
                ),
                error: (err, _) => StatePanel(
                  icon: Icons.error_outline_rounded,
                  title: 'Could not load stories',
                  message: formatApiError(err),
                  actionLabel: 'Retry',
                  onAction: () => ref.invalidate(storiesProvider(_selected)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Screen 12: Story Details — Parallax hero, reading progress bar, verification badge,
/// source citation, and "Explain it simply" Footsteps AI action.
class StoryDetailScreen extends ConsumerStatefulWidget {
  const StoryDetailScreen({super.key, required this.storyId});

  final int storyId;

  @override
  ConsumerState<StoryDetailScreen> createState() => _StoryDetailScreenState();
}

class _StoryDetailScreenState extends ConsumerState<StoryDetailScreen> {
  final _scrollCtrl = ScrollController();
  Future<Story>? _storyFuture;
  double _progress = 0;
  String? _simpleSummary;
  bool _loadingSimple = false;

  @override
  void initState() {
    super.initState();
    _storyFuture = ref.read(contentRepoProvider).getStory(widget.storyId);
    _scrollCtrl.addListener(() {
      if (!_scrollCtrl.hasClients || _scrollCtrl.position.maxScrollExtent <= 0) {
        return;
      }
      final next = (_scrollCtrl.offset / _scrollCtrl.position.maxScrollExtent)
          .clamp(0.0, 1.0);
      if ((next - _progress).abs() >= 0.005) {
        setState(() => _progress = next);
      }
    });
  }

  @override
  void didUpdateWidget(covariant StoryDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.storyId != widget.storyId) {
      _storyFuture = ref.read(contentRepoProvider).getStory(widget.storyId);
      _simpleSummary = null;
      _progress = 0;
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AmbientBackdrop(
        child: FutureBuilder<Story>(
          future: _storyFuture,
          builder: (context, snap) {
            if (!snap.hasData) {
              if (snap.hasError) {
                return SafeArea(
                  child: StatePanel(
                    icon: Icons.error_outline_rounded,
                    title: 'Story unavailable',
                    message: formatApiError(snap.error!),
                  ),
                );
              }
              return const Center(
                child: CircularProgressIndicator(color: AppColors.antiqueGold),
              );
            }
            final s = snap.data!;
            return Stack(
              children: [
                CustomScrollView(
                  controller: _scrollCtrl,
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 260,
                      pinned: true,
                      backgroundColor: AppColors.midnightInk,
                      flexibleSpace: FlexibleSpaceBar(
                        background: HeritageImage(
                          url: s.heroImageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              StatusBadgeChip(
                                label: HeritageLabels.verificationText(
                                  s.verificationLabel,
                                ),
                                color: AppColors.layerStories,
                                compact: true,
                              ),
                              StatusBadgeChip(
                                label: '${s.readTimeMinutes} min read',
                                color: AppColors.antiqueGold,
                                compact: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            s.title,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'By ${s.authorName}',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(height: 14),
                          GlassSurface(
                            borderColor: AppColors.electricViolet.withValues(
                              alpha: 0.45,
                            ),
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Explain It Simply (Footsteps AI)',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: _loadingSimple
                                          ? null
                                          : () async {
                                              setState(
                                                () => _loadingSimple = true,
                                              );
                                              try {
                                                final ans = await ref
                                                    .read(
                                                      civicGuideRepoProvider,
                                                    )
                                                    .explainStory(
                                                      storyId: s.id!,
                                                    );
                                                if (mounted) {
                                                  setState(
                                                    () => _simpleSummary =
                                                        ans.answer,
                                                  );
                                                }
                                              } catch (e) {
                                                if (mounted) {
                                                  setState(
                                                    () => _simpleSummary =
                                                        formatApiError(e),
                                                  );
                                                }
                                              } finally {
                                                if (mounted) {
                                                  setState(
                                                    () =>
                                                        _loadingSimple = false,
                                                  );
                                                }
                                              }
                                            },
                                      child: Text(
                                        _loadingSimple
                                            ? 'Reading…'
                                            : 'Simplify',
                                      ),
                                    ),
                                  ],
                                ),
                                if (_simpleSummary != null)
                                  Text(
                                    _simpleSummary!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            s.bodyMarkdown,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge?.copyWith(height: 1.65),
                          ),
                          const SizedBox(height: 20),
                          GlassSurface(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.source_outlined,
                                  color: AppColors.antiqueGold,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Source: ${s.sourceName}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      EmergencyActions.openExternalUrl(
                                        context,
                                        s.sourceUrl,
                                      ),
                                  child: const Text('Open'),
                                ),
                              ],
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    bottom: false,
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 3,
                      backgroundColor: Colors.transparent,
                      color: AppColors.antiqueGold,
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
