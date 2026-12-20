import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/pdf_export_service.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 21: Government Heritage Panel — Adaptive Side Panel.
/// - On phones: slide-over glass side drawer
/// - On tablets / web / wide screens: persistent right-hand panel
/// - Strictly role-gated server-side (`authority` / `moderator`). Citizen tokens are rejected.
class GovernmentHeritagePanel extends ConsumerStatefulWidget {
  const GovernmentHeritagePanel({super.key, this.onClose});

  final VoidCallback? onClose;

  @override
  ConsumerState<GovernmentHeritagePanel> createState() =>
      _GovernmentHeritagePanelState();
}

class _GovernmentHeritagePanelState
    extends ConsumerState<GovernmentHeritagePanel> {
  bool _exporting = false;
  Future<AuthorityDashboardDto>? _dashboardFuture;
  int? _cachedPlaceId;
  int? _cachedAuthVersion;

  Future<void> _exportPdf(int placeId) async {
    setState(() => _exporting = true);
    try {
      final export = await ref
          .read(civicGuideRepoProvider)
          .exportPlaceSummary(placeId);
      await PdfExportService.exportAndPreview(export);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(formatApiError(e))));
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedPlaceId = ref.watch(selectedAuthorityPlaceIdProvider);
    final authVersion = ref.watch(authVersionProvider);
    if (_dashboardFuture == null ||
        _cachedPlaceId != selectedPlaceId ||
        _cachedAuthVersion != authVersion) {
      _cachedPlaceId = selectedPlaceId;
      _cachedAuthVersion = authVersion;
      _dashboardFuture = ref
          .read(civicGuideRepoProvider)
          .getAuthorityDashboard(selectedPlaceId: selectedPlaceId);
    }
    final future = _dashboardFuture!;

    return GlassSurface(
      enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
      blurSigma: 20,
      borderRadius: BorderRadius.zero,
      tintColor: const Color(0xEB0E1220),
      borderColor: AppColors.mutedTeal.withValues(alpha: 0.35),
      child: SafeArea(
        child: Column(
          children: [
            // Panel header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance_rounded,
                    color: AppColors.mutedTeal,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Heritage Authority Panel',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'Role-gated civic oversight • Side Panel',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  if (widget.onClose != null)
                    IconButton(
                      tooltip: 'Close panel',
                      onPressed: widget.onClose,
                      icon: const Icon(Icons.close_rounded),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: FutureBuilder<AuthorityDashboardDto>(
                future: future,
                builder: (context, snap) {
                  if (snap.hasError) {
                    return StatePanel(
                      icon: Icons.lock_outline_rounded,
                      accentColor: AppColors.mutedTeal,
                      title: 'Authority Access Restricted',
                      message:
                          '${formatApiError(snap.error!)}\n\nAuthority and Moderator roles are assigned strictly in the backend (`user_role` table) and never self-selected in the app.',
                      actionLabel: 'Sign In / Profile',
                      onAction: () {
                        widget.onClose?.call();
                        context.push('/profile');
                      },
                    );
                  }
                  if (!snap.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mutedTeal,
                      ),
                    );
                  }
                  final dash = snap.data!;
                  final place = dash.selectedPlace;
                  final cond = dash.conditionRecord;

                  return ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      // KPI strip
                      Row(
                        children: [
                          _KpiTile(
                            label: 'Monuments',
                            value: '${dash.totalMonuments}',
                            color: AppColors.antiqueGold,
                          ),
                          const SizedBox(width: 6),
                          _KpiTile(
                            label: 'At Risk',
                            value: '${dash.atRiskCount}',
                            color: AppColors.statusAtRisk,
                          ),
                          const SizedBox(width: 6),
                          _KpiTile(
                            label: 'Open Reports',
                            value: '${dash.openReportsCount}',
                            color: AppColors.statusNeedsAttention,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      if (place != null) ...[
                        GlassSurface(
                          padding: const EdgeInsets.all(12),
                          borderColor: cond != null
                              ? HeritageLabels.conditionColor(
                                  cond.status,
                                ).withValues(alpha: 0.5)
                              : null,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      place.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                  ),
                                  if (cond != null)
                                    StatusBadgeChip(
                                      label: HeritageLabels.conditionText(
                                        cond.status,
                                      ),
                                      color: HeritageLabels.conditionColor(
                                        cond.status,
                                      ),
                                      compact: true,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              if (cond != null) ...[
                                Text(
                                  cond.summary,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Source: ${cond.sourceName} (${cond.assessedDate})',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.mutedTeal,
                                    foregroundColor: AppColors.midnightInk,
                                  ),
                                  onPressed: _exporting
                                      ? null
                                      : () => _exportPdf(place.id!),
                                  icon: const Icon(
                                    Icons.picture_as_pdf_rounded,
                                    size: 17,
                                  ),
                                  label: Text(
                                    _exporting
                                        ? 'Generating PDF…'
                                        : 'Export Official Summary (PDF)',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Prevention Measures Checklist
                        Text(
                          'Prevention Measures (${dash.preventionMeasures.length})',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        ...dash.preventionMeasures.map(
                          (pm) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: GlassSurface(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          pm.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12.5,
                                          ),
                                        ),
                                      ),
                                      StatusBadgeChip(
                                        label: pm.status.name,
                                        color:
                                            pm.reviewState ==
                                                ReviewState.official
                                            ? AppColors.mutedTeal
                                            : AppColors.statusNeedsAttention,
                                        compact: true,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    pm.description,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelSmall,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Dept: ${pm.responsibleDepartment} • ${pm.reviewState == ReviewState.official ? "Official citation" : "Pending official review"}',
                                    style: const TextStyle(
                                      color: AppColors.antiqueGold,
                                      fontSize: 10.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),
                        // Historical Timeline Comparison Strip (visual only)
                        if (dash.timelineAssets.isNotEmpty) ...[
                          Text(
                            'Archival Comparison Strip (Visual Only)',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            height: 86,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: dash.timelineAssets.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final a = dash.timelineAssets[i];
                                return Column(
                                  children: [
                                    HeritageImage(
                                      url: a.thumbnailUrl,
                                      width: 96,
                                      height: 62,
                                      borderRadius: AppRadii.smBorder,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      a.yearLabel,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelSmall,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],

                        // Incoming citizen damage reports
                        Text(
                          'Citizen Reports (${dash.recentReports.length})',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        if (dash.recentReports.isEmpty)
                          Text(
                            'No citizen damage reports filed for this monument.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          )
                        else
                          ...dash.recentReports.map(
                            (r) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: GlassSurface(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          HeritageLabels.damageCategoryText(
                                            r.category,
                                          ),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        StatusBadgeChip(
                                          label:
                                              HeritageLabels.reportStatusText(
                                                r.status,
                                              ),
                                          color: AppColors.antiqueGold,
                                          compact: true,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      r.description,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                        const SizedBox(height: 12),
                        // Audit log
                        Text(
                          'Recent Audit Log (${dash.recentAuditLogs.length})',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        ...dash.recentAuditLogs
                            .take(5)
                            .map(
                              (l) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  '• [${l.actorRole}] ${l.action} (${l.targetType}#${l.targetId})',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ),
                            ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GlassSurface(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        borderColor: color.withValues(alpha: 0.4),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
