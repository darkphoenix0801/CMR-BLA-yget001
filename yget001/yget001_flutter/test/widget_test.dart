import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yget001/core/theme/app_theme.dart';
import 'package:yget001/core/theme/app_tokens.dart';
import 'package:yget001/widgets/glass/heritage_badges.dart';
import 'package:yget001/widgets/loading/state_widgets.dart';
import 'package:yget001_client/yget001_client.dart';

void main() {
  testWidgets('StatusBadgeChip renders condition label clearly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildDarkTheme(),
        home: const Scaffold(
          body: StatusBadgeChip(
            label: 'Needs attention',
            color: AppColors.statusNeedsAttention,
          ),
        ),
      ),
    );
    expect(find.text('Needs attention'), findsOneWidget);
  });

  testWidgets('StatePanel displays retry button when onAction provided', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildDarkTheme(),
        home: Scaffold(
          body: StatePanel(
            icon: Icons.cloud_off_rounded,
            title: 'Offline',
            message: 'Using cached records.',
            actionLabel: 'Retry',
            onAction: () => tapped = true,
          ),
        ),
      ),
    );
    await tester.tap(find.text('Retry'));
    expect(tapped, isTrue);
  });

  test('HeritageLabels maps trust badges and distances accurately', () {
    expect(
      HeritageLabels.assetBadgeText(AssetBadge.authenticArchivalPhotograph),
      'Authentic Archival Photograph',
    );
    expect(HeritageLabels.formatDistance(450), '450 m');
    expect(HeritageLabels.formatDistance(2400), '2.4 km');
  });
}
