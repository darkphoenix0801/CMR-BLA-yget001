import '../generated/protocol.dart';
import 'seed_data.dart';

/// Strict provenance validator run by CI / `bin/validate_seed.dart`.
/// Fails if any seeded asset lacks source, license, year/range, badge, or attribution,
/// or if any condition record lacks a source.
class SeedValidator {
  SeedValidator._();

  static List<String> validate(List<SeedPlaceBundle> bundles) {
    final errors = <String>[];
    if (bundles.isEmpty) {
      errors.add('Seed contains zero places.');
      return errors;
    }

    for (final bundle in bundles) {
      final name = bundle.place.name;
      if (bundle.place.sourceName.trim().isEmpty ||
          !bundle.place.sourceUrl.startsWith('http')) {
        errors.add('[$name] Place missing valid sourceName/sourceUrl.');
      }

      if (bundle.assets.isEmpty) {
        errors.add('[$name] Must have at least one sourced asset.');
      }

      for (final asset in bundle.assets) {
        if (asset.sourceName.trim().isEmpty) {
          errors.add('[$name] Asset "${asset.title}" missing sourceName.');
        }
        if (!asset.sourceUrl.startsWith('http')) {
          errors.add('[$name] Asset "${asset.title}" missing valid sourceUrl.');
        }
        if (!asset.imageUrl.startsWith('http')) {
          errors.add('[$name] Asset "${asset.title}" missing valid imageUrl.');
        }
        if (asset.license.trim().isEmpty) {
          errors.add('[$name] Asset "${asset.title}" missing license.');
        }
        if (asset.yearLabel.trim().isEmpty) {
          errors.add('[$name] Asset "${asset.title}" missing yearLabel.');
        }
        if (asset.attributionText.trim().isEmpty) {
          errors.add('[$name] Asset "${asset.title}" missing attributionText.');
        }
        if (asset.assetBadge == AssetBadge.aiGeneratedIllustration &&
            asset.verificationLabel ==
                VerificationLabel.verifiedHistoricalRecord) {
          errors.add(
            '[$name] TRUST VIOLATION: AI image "${asset.title}" marked verifiedHistoricalRecord!',
          );
        }
      }

      final cond = bundle.conditionRecord;
      if (cond.status != ConditionStatus.unknown &&
          (cond.sourceName.trim().isEmpty ||
              !cond.sourceUrl.startsWith('http'))) {
        errors.add(
          '[$name] Condition status "${cond.status.name}" lacks a cited source.',
        );
      }

      for (final m in bundle.sampleMemories) {
        if (!m.isSampleData) {
          errors.add('[$name] Seeded memory "${m.title}" must be marked isSampleData: true.');
        }
      }
    }

    return errors;
  }
}
