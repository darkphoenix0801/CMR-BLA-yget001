import 'package:flutter/material.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/theme/app_tokens.dart';

/// Human-readable formatting and color mappings for trust, condition, and layer badges.
class HeritageLabels {
  HeritageLabels._();

  static Color conditionColor(ConditionStatus status) => switch (status) {
        ConditionStatus.good => AppColors.statusGood,
        ConditionStatus.fair => AppColors.statusFair,
        ConditionStatus.needsAttention => AppColors.statusNeedsAttention,
        ConditionStatus.atRisk => AppColors.statusAtRisk,
        ConditionStatus.unknown => AppColors.statusUnknown,
      };

  static String conditionText(ConditionStatus status) => switch (status) {
        ConditionStatus.good => 'Good',
        ConditionStatus.fair => 'Fair',
        ConditionStatus.needsAttention => 'Needs attention',
        ConditionStatus.atRisk => 'At risk',
        ConditionStatus.unknown => 'Unknown',
      };

  static String assetBadgeText(AssetBadge badge) => switch (badge) {
        AssetBadge.authenticArchivalPhotograph => 'Authentic Archival Photograph',
        AssetBadge.contemporaryReferencePhotograph => 'Contemporary Reference Photograph',
        AssetBadge.historicalIllustration => 'Historical Illustration',
        AssetBadge.digitalReconstruction => 'Digital Reconstruction',
        AssetBadge.aiGeneratedIllustration => 'AI-Generated Illustration',
        AssetBadge.communityPhotograph => 'Community Photograph',
      };

  static String verificationText(VerificationLabel label) => switch (label) {
        VerificationLabel.verifiedHistoricalRecord => 'Verified Historical Record',
        VerificationLabel.editorialStory => 'Editorial Story',
        VerificationLabel.communityMemory => 'Community Memory',
        VerificationLabel.personalRecollection => 'Personal Recollection',
        VerificationLabel.unknownUnverified => 'Unknown / Unverified',
      };

  static String formatDistance(double? meters) {
    if (meters == null) return 'Distance unavailable';
    if (meters < 1000) return '${meters.round()} m';
    return '${(meters / 1000).toStringAsFixed(1)} km';
  }

  static String damageCategoryText(DamageCategory c) => switch (c) {
        DamageCategory.cracks => 'Cracks',
        DamageCategory.vegetationGrowth => 'Vegetation growth',
        DamageCategory.vandalism => 'Vandalism',
        DamageCategory.encroachment => 'Encroachment',
        DamageCategory.waterSeepage => 'Water seepage',
        DamageCategory.structuralMovement => 'Structural movement',
      };

  static String reportStatusText(DamageReportStatus s) => switch (s) {
        DamageReportStatus.submitted => 'Submitted',
        DamageReportStatus.underReview => 'Under review',
        DamageReportStatus.forwarded => 'Forwarded',
        DamageReportStatus.resolved => 'Resolved',
      };

  static String storyCategoryText(StoryCategory c) => switch (c) {
        StoryCategory.events => 'Events',
        StoryCategory.culture => 'Culture',
        StoryCategory.architecture => 'Architecture',
        StoryCategory.people => 'People',
        StoryCategory.forgottenPlaces => 'Forgotten places',
        StoryCategory.legends => 'Legends',
        StoryCategory.personalMemories => 'Personal memories',
      };

  static String preventionCategoryText(PreventionCategory c) => switch (c) {
        PreventionCategory.structuralMonitoring => 'Structural monitoring',
        PreventionCategory.moistureControl => 'Moisture control',
        PreventionCategory.vegetationRemoval => 'Vegetation removal',
        PreventionCategory.crowdManagement => 'Crowd management',
        PreventionCategory.vibrationTrafficControl => 'Vibration & traffic control',
        PreventionCategory.fireSafety => 'Fire safety',
        PreventionCategory.signage => 'Signage',
      };
}

class StatusBadgeChip extends StatelessWidget {
  const StatusBadgeChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color color;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: AppRadii.pillBorder,
        border: Border.all(color: color.withValues(alpha: 0.50), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12 : 14, color: color),
            const SizedBox(width: 5),
          ] else ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: compact ? 10.5 : 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
