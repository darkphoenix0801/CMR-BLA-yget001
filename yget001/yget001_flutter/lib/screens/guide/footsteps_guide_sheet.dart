import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';

/// Screen 24: Footsteps AI — The Time Guide (frosted sheet opened from Time Orb).
/// - Grounded ONLY in approved server records
/// - Clickable gold Source Chips opening Authenticity Center
/// - EN / TE / HI / UR switcher (labels non-English as "Machine-translated")
/// - Thumbs up / down feedback
/// - "Plan my heritage walk" deterministic route planner
class FootstepsGuideSheet extends ConsumerStatefulWidget {
  const FootstepsGuideSheet({
    super.key,
    required this.placeId,
    required this.placeName,
    this.placeSlug,
  });

  final int placeId;
  final String placeName;
  final String? placeSlug;

  static Future<void> show(
    BuildContext context, {
    required int placeId,
    required String placeName,
    String? placeSlug,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FootstepsGuideSheet(
        placeId: placeId,
        placeName: placeName,
        placeSlug: placeSlug,
      ),
    );
  }

  @override
  ConsumerState<FootstepsGuideSheet> createState() => _FootstepsGuideSheetState();
}

class _FootstepsGuideSheetState extends ConsumerState<FootstepsGuideSheet> {
  final _qCtrl = TextEditingController();
  GuideAnswerDto? _answer;
  String? _lastQuestion;
  bool _thinking = false;
  String? _error;
  List<GuideSuggestedQuestionDto> _suggestions = [];
  WalkPlanDto? _walkPlan;
  int _walkMinutes = 90;

  @override
  void initState() {
    super.initState();
    _loadSuggestions();
  }

  @override
  void dispose() {
    _qCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadSuggestions() async {
    try {
      final items = await ref
          .read(civicGuideRepoProvider)
          .getSuggestedQuestions(widget.placeId);
      if (mounted) setState(() => _suggestions = items);
    } catch (_) {}
  }

  Future<void> _ask(String question) async {
    final trimmed = question.trim();
    if (trimmed.isEmpty) return;
    setState(() {
      _thinking = true;
      _error = null;
      _lastQuestion = trimmed;
      _walkPlan = null;
    });
    try {
      final lang = ref.read(appSettingsProvider).selectedLanguage;
      final res = await ref.read(civicGuideRepoProvider).askGuide(
            placeId: widget.placeId,
            question: trimmed,
            language: lang,
          );
      if (mounted) setState(() => _answer = res);
    } catch (e) {
      if (mounted) setState(() => _error = formatApiError(e));
    } finally {
      if (mounted) setState(() => _thinking = false);
    }
  }

  Future<void> _planWalk() async {
    setState(() {
      _thinking = true;
      _error = null;
      _answer = null;
    });
    try {
      final loc = ref.read(currentLocationProvider).valueOrNull;
      final plan = await ref.read(civicGuideRepoProvider).planWalk(
            minutesAvailable: _walkMinutes,
            interests: const ['architecture', 'history'],
            lat: loc?.latitude,
            lng: loc?.longitude,
          );
      if (mounted) setState(() => _walkPlan = plan);
    } catch (e) {
      if (mounted) setState(() => _error = formatApiError(e));
    } finally {
      if (mounted) setState(() => _thinking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appSettingsProvider).selectedLanguage;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.78,
        minChildSize: 0.45,
        maxChildSize: 0.94,
        builder: (context, scrollCtrl) {
          return GlassSurface(
            enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
            blurSigma: 20,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.lg)),
            borderColor: AppColors.softCyan.withValues(alpha: 0.45),
            tintColor: const Color(0xE00E1020),
            child: ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: AppRadii.pillBorder,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [AppColors.electricViolet, AppColors.softCyan],
                        ),
                      ),
                      child: const Icon(Icons.auto_awesome_rounded,
                          color: AppColors.midnightInk, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Footsteps AI • Time Guide',
                              style: Theme.of(context).textTheme.titleLarge),
                          Text('Grounded in ${widget.placeName} records',
                              style: Theme.of(context).textTheme.labelSmall),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Language selector (EN / TE / HI / UR)
                Wrap(
                  spacing: 6,
                  children: [
                    for (final entry in const [
                      ('en', 'English'),
                      ('te', 'Telugu'),
                      ('hi', 'Hindi'),
                      ('ur', 'Urdu'),
                    ])
                      ChoiceChip(
                        label: Text(entry.$2),
                        selected: lang == entry.$1,
                        onSelected: (_) => ref
                            .read(appSettingsProvider.notifier)
                            .setGuideLanguage(entry.$1),
                      ),
                  ],
                ),
                if (lang != 'en') ...[
                  const SizedBox(height: 6),
                  const StatusBadgeChip(
                    label: 'Machine-translated — unverified for native review',
                    color: AppColors.statusNeedsAttention,
                    compact: true,
                  ),
                ],
                const SizedBox(height: 12),

                // Suggested question chips
                if (_suggestions.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: _suggestions
                        .map(
                          (s) => ActionChip(
                            label: Text(s.prompt, style: const TextStyle(fontSize: 11.5)),
                            onPressed: () {
                              if (s.actionType == 'openComparison' &&
                                  widget.placeSlug != null) {
                                Navigator.pop(context);
                                context.push('/comparison/${widget.placeSlug}');
                              } else {
                                _qCtrl.text = s.prompt;
                                _ask(s.prompt);
                              }
                            },
                          ),
                        )
                        .toList(),
                  ),
                const SizedBox(height: 12),

                // Ask box
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _qCtrl,
                        onSubmitted: _ask,
                        decoration: const InputDecoration(
                          hintText: 'Ask about this place…',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.electricViolet,
                      ),
                      onPressed: _thinking ? null : () => _ask(_qCtrl.text),
                      icon: const Icon(Icons.send_rounded, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (_thinking)
                  const GlassSurface(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.softCyan),
                        ),
                        SizedBox(width: 10),
                        Text('Reading the records…'),
                      ],
                    ),
                  ),
                if (_error != null)
                  Text(_error!,
                      style: const TextStyle(color: AppColors.statusAtRisk)),

                if (_answer != null) ...[
                  GlassSurface(
                    borderColor: AppColors.antiqueGold.withValues(alpha: 0.45),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            StatusBadgeChip(
                              label: _answer!.badgeLabel,
                              color: AppColors.softCyan,
                              compact: true,
                            ),
                            StatusBadgeChip(
                              label: _answer!.modelVersion,
                              color: AppColors.textMuted,
                              compact: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(_answer!.answer,
                            style: Theme.of(context).textTheme.bodyLarge),
                        const SizedBox(height: 10),
                        if (_answer!.citations.isNotEmpty) ...[
                          Text('Sources used',
                              style: Theme.of(context).textTheme.labelSmall),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _answer!.citations
                                .map(
                                  (c) => ActionChip(
                                    avatar: const Icon(Icons.verified_outlined,
                                        size: 14, color: AppColors.antiqueGold),
                                    label: Text(
                                      '${c.yearLabel ?? c.recordType}: ${c.title}',
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                      context.push(
                                          '/authenticity?placeId=${widget.placeId}');
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            IconButton(
                              tooltip: 'Copy answer',
                              onPressed: () {
                                Clipboard.setData(
                                    ClipboardData(text: _answer!.answer));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Answer copied.')),
                                );
                              },
                              icon: const Icon(Icons.copy_rounded, size: 18),
                            ),
                            IconButton(
                              tooltip: 'Helpful',
                              onPressed: () => _sendFeedback(true),
                              icon: const Icon(Icons.thumb_up_outlined, size: 18),
                            ),
                            IconButton(
                              tooltip: 'Not helpful',
                              onPressed: () => _sendFeedback(false),
                              icon: const Icon(Icons.thumb_down_outlined, size: 18),
                            ),
                          ],
                        ),
                        Text(_answer!.disclaimer,
                            style: Theme.of(context).textTheme.labelSmall),
                      ],
                    ),
                  ),
                ],

                const Divider(height: 28),
                // Plan my heritage walk
                Text('Plan My Heritage Walk',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text('$_walkMinutes min',
                        style: const TextStyle(
                            color: AppColors.antiqueGold, fontWeight: FontWeight.w700)),
                    Expanded(
                      child: Slider(
                        min: 60,
                        max: 240,
                        divisions: 6,
                        value: _walkMinutes.toDouble(),
                        activeColor: AppColors.antiqueGold,
                        onChanged: (v) => setState(() => _walkMinutes = v.round()),
                      ),
                    ),
                    FilledButton.tonal(
                      onPressed: _thinking ? null : _planWalk,
                      child: const Text('Plan Walk'),
                    ),
                  ],
                ),
                if (_walkPlan != null)
                  GlassSurface(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_walkPlan!.title,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          '~${_walkPlan!.totalDistanceKm} km • ${_walkPlan!.badgeLabel}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        const SizedBox(height: 6),
                        ..._walkPlan!.stops.map(
                          (st) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text('${st.order}. ${st.place.name} — ${st.intro}',
                                style: Theme.of(context).textTheme.bodyMedium),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _sendFeedback(bool isHelpful) async {
    if (_answer == null || _lastQuestion == null) return;
    try {
      await ref.read(civicGuideRepoProvider).submitGuideFeedback(
            placeId: widget.placeId,
            question: _lastQuestion!,
            answerSnippet: _answer!.answer.length > 480
                ? _answer!.answer.substring(0, 480)
                : _answer!.answer,
            citedIds: _answer!.citations
                .map((c) => '${c.recordType}#${c.recordId}')
                .toList(),
            isHelpful: isHelpful,
            modelVersion: _answer!.modelVersion,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Feedback recorded. Thank you!')),
        );
      }
    } catch (_) {}
  }
}
