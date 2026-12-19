import 'dart:io';

import 'package:yget001_server/src/seed/seed_data.dart';
import 'package:yget001_server/src/seed/seed_validator.dart';

void main() {
  final bundles = SeedData.buildBundles();
  final errors = SeedValidator.validate(bundles);
  if (errors.isNotEmpty) {
    stderr.writeln('SEED VALIDATION FAILED (${errors.length} issue(s)):');
    for (final err in errors) {
      stderr.writeln('  - $err');
    }
    exit(1);
  }
  final assetCount = bundles.fold<int>(0, (sum, b) => sum + b.assets.length);
  stdout.writeln(
    'SEED VALIDATION PASSED: ${bundles.length} places, $assetCount sourced assets verified.',
  );
}
