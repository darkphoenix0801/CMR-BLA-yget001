import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 20: Condition, Visitor Advisories & Citizen Damage Report submission.
/// Includes Reporter Status Trail (Submitted → Under review → Forwarded → Resolved).
class ConditionReportScreen extends ConsumerStatefulWidget {
  const ConditionReportScreen({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<ConditionReportScreen> createState() =>
      _ConditionReportScreenState();
}

class _ConditionReportScreenState extends ConsumerState<ConditionReportScreen> {
  final _descCtrl = TextEditingController();
  DamageCategory _category = DamageCategory.cracks;
  bool _stripExif = true;
  bool _submitting = false;

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitReport(Place place) async {
    if (_descCtrl.text.trim().length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please describe the issue (at least 10 characters).'),
        ),
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      final loc = ref.read(currentLocationProvider).valueOrNull;
      await ref
          .read(civicGuideRepoProvider)
          .submitDamageReport(
            placeId: place.id!,
            category: _category,
            description: _descCtrl.text,
            latitude: loc?.latitude ?? place.latitude,
            longitude: loc?.longitude ?? place.longitude,
            exifStrippedConfirmed: _stripExif,
          );
      _descCtrl.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Report submitted to moderation & Government Heritage Panel.',
            ),
          ),
        );
        setState(() {});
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
    final bundleAsync = ref.watch(placeBundleProvider(widget.slug));

    return Scaffold(
      appBar: AppBar(title: const Text('Condition & Report Issue')),
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) {
            final cond = bundle.conditionRecord;
            final status = cond?.status ?? ConditionStatus.unknown;
            final statusColor = HeritageLabels.conditionColor(status);

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                GlassSurface(
                  borderColor: statusColor.withValues(alpha: 0.5),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              bundle.place.name,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ),
                          StatusBadgeChip(
                            label: HeritageLabels.conditionText(status),
                            color: statusColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        cond?.summary ??
                            'No cited assessment available. Defaulting to Unknown.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Source: ${cond?.sourceName ?? "None"} • Assessed: ${cond?.assessedDate ?? "Unassessed"}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.antiqueGold,
                        ),
                      ),
                      if (cond != null)
                        TextButton.icon(
                          onPressed: () => EmergencyActions.openExternalUrl(
                            context,
                            cond.sourceUrl,
                          ),
                          icon: const Icon(Icons.open_in_new_rounded, size: 15),
                          label: const Text('View source'),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),
                Text(
                  'What You Can Do',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ...bundle.visitorAdvisories.map(
                  (adv) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GlassSurface(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_outline_rounded,
                            color: AppColors.mutedTeal,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  adv.title,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  adv.detail,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  adv.sourceLabel,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),
                Text(
                  'Report Visible Damage',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                GlassSurface(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<DamageCategory>(
                        initialValue: _category,
                        dropdownColor: AppColors.obsidian,
                        decoration: const InputDecoration(
                          labelText: 'Issue category',
                        ),
                        items: DamageCategory.values
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(
                                  HeritageLabels.damageCategoryText(c),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _category = v ?? _category),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _descCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Describe location & observation',
                          hintText:
                              'e.g. Vertical hairline crack near lower west arch',
                        ),
                      ),
                      const SizedBox(height: 8),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _stripExif,
                        onChanged: (v) =>
                            setState(() => _stripExif = v ?? true),
                        title: const Text(
                          'Strip camera EXIF GPS metadata before storing photo',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        onPressed: _submitting
                            ? null
                            : () => _submitReport(bundle.place),
                        icon: const Icon(Icons.send_rounded, size: 18),
                        label: Text(
                          _submitting ? 'Submitting…' : 'Submit Issue Report',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _MyReportsTrail(),
              ],
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.antiqueGold),
          ),
          error: (err, _) => StatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Condition data unavailable',
            message: formatApiError(err),
          ),
        ),
      ),
    );
  }
}

class _MyReportsTrail extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(authVersionProvider);
    return FutureBuilder<List<DamageReport>>(
      future: ref.read(civicGuideRepoProvider).getMyReports(),
      builder: (context, snap) {
        if (snap.hasError) {
          return GlassSurface(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Sign in from Profile to track your submitted damage report status trail.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }
        final reports = snap.data ?? [];
        if (reports.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Submitted Reports Trail',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ...reports.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GlassSurface(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            HeritageLabels.damageCategoryText(r.category),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          StatusBadgeChip(
                            label: HeritageLabels.reportStatusText(r.status),
                            color: AppColors.antiqueGold,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        r.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (r.officialNote != null)
                        Text(
                          'Authority note: ${r.officialNote}',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: AppColors.mutedTeal),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
