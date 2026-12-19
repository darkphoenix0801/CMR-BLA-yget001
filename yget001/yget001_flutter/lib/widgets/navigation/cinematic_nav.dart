import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../glass/glass_surface.dart';

/// Custom painter drawing a stylized Charminar silhouette that fills progressively
/// with antique gold light while a thin timeline rail draws underneath.
class CharminarSilhouettePainter extends CustomPainter {
  CharminarSilhouettePainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final baseY = h * 0.80;

    final outlinePaint = Paint()
      ..color = AppColors.antiqueGold.withValues(alpha: 0.35 + 0.5 * progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    // Base plinth
    path.moveTo(cx - w * 0.34, baseY);
    path.lineTo(cx + w * 0.34, baseY);

    // Left outer minaret
    path.moveTo(cx - w * 0.28, baseY);
    path.lineTo(cx - w * 0.27, h * 0.22);
    path.quadraticBezierTo(cx - w * 0.24, h * 0.14, cx - w * 0.21, h * 0.22);
    path.lineTo(cx - w * 0.20, baseY);

    // Right outer minaret
    path.moveTo(cx + w * 0.20, baseY);
    path.lineTo(cx + w * 0.21, h * 0.22);
    path.quadraticBezierTo(cx + w * 0.24, h * 0.14, cx + w * 0.27, h * 0.22);
    path.lineTo(cx + w * 0.28, baseY);

    // Inner minaret hints (depth)
    path.moveTo(cx - w * 0.17, h * 0.42);
    path.lineTo(cx - w * 0.16, h * 0.29);
    path.quadraticBezierTo(cx - w * 0.145, h * 0.23, cx - w * 0.13, h * 0.29);
    path.lineTo(cx - w * 0.125, h * 0.42);

    path.moveTo(cx + w * 0.125, h * 0.42);
    path.lineTo(cx + w * 0.13, h * 0.29);
    path.quadraticBezierTo(cx + w * 0.145, h * 0.23, cx + w * 0.16, h * 0.29);
    path.lineTo(cx + w * 0.17, h * 0.42);

    // Main central facade cornice & upper mosque arcade
    path.moveTo(cx - w * 0.20, h * 0.43);
    path.lineTo(cx + w * 0.20, h * 0.43);
    path.moveTo(cx - w * 0.20, h * 0.50);
    path.lineTo(cx + w * 0.20, h * 0.50);

    // Central pointed grand arch
    path.moveTo(cx - w * 0.11, baseY);
    path.lineTo(cx - w * 0.11, h * 0.65);
    path.quadraticBezierTo(cx - w * 0.09, h * 0.54, cx, h * 0.53);
    path.quadraticBezierTo(cx + w * 0.09, h * 0.54, cx + w * 0.11, h * 0.65);
    path.lineTo(cx + w * 0.11, baseY);

    // Warm gold fill rising upward
    final fillTop = baseY - (baseY - h * 0.14) * progress;
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, fillTop, w, baseY));
    final glowFill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.antiqueGold.withValues(alpha: 0.48),
          AppColors.antiqueGold.withValues(alpha: 0.12),
        ],
      ).createShader(Rect.fromLTRB(0, h * 0.14, w, baseY));
    canvas.drawRect(
      Rect.fromLTRB(cx - w * 0.28, h * 0.16, cx + w * 0.28, baseY),
      glowFill,
    );
    canvas.restore();

    // Draw silhouette strokes
    canvas.drawPath(path, outlinePaint);

    // Balcony collars on outer minarets
    for (final yFrac in [0.34, 0.52, 0.68]) {
      final y = h * yFrac;
      canvas.drawLine(Offset(cx - w * 0.29, y), Offset(cx - w * 0.19, y), outlinePaint);
      canvas.drawLine(Offset(cx + w * 0.19, y), Offset(cx + w * 0.29, y), outlinePaint);
    }

    // Thin timeline rail drawing beneath the monument
    final railY = h * 0.90;
    final railStart = w * 0.10;
    final railEnd = w * 0.90;
    final railCurrent = railStart + (railEnd - railStart) * progress;
    final railBg = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..strokeWidth = 2;
    final railFg = Paint()
      ..color = AppColors.antiqueGold
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(railStart, railY), Offset(railEnd, railY), railBg);
    canvas.drawLine(Offset(railStart, railY), Offset(railCurrent, railY), railFg);
    canvas.drawCircle(
      Offset(railCurrent, railY),
      4.2,
      Paint()..color = AppColors.antiqueGold,
    );
  }

  @override
  bool shouldRepaint(covariant CharminarSilhouettePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// The Time Orb — softly breathing violet-to-cyan glass orb entering Footsteps AI.
/// Respects system reduce-motion by displaying a calm static orb.
class TimeOrbButton extends StatefulWidget {
  const TimeOrbButton({
    super.key,
    required this.onTap,
    this.isThinking = false,
    this.size = 50,
  });

  final VoidCallback onTap;
  final bool isThinking;
  final double size;

  @override
  State<TimeOrbButton> createState() => _TimeOrbButtonState();
}

class _TimeOrbButtonState extends State<TimeOrbButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      button: true,
      label: 'Open Footsteps AI Time Guide',
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            final t = reduceMotion ? 0.5 : _ctrl.value;
            final scale = widget.isThinking ? 0.94 + t * 0.14 : 0.98 + t * 0.05;
            return Transform.scale(
              scale: scale,
              child: Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.electricViolet,
                      AppColors.auroraPurple,
                      AppColors.softCyan,
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.45),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.softCyan.withValues(alpha: 0.25 + t * 0.22),
                      blurRadius: 16 + t * 8,
                      spreadRadius: 1,
                    ),
                    BoxShadow(
                      color: AppColors.electricViolet.withValues(alpha: 0.35),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: AppColors.midnightInk,
                  size: 22,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Floating frosted bottom navigation pill with:
/// Discover | Map | [Raised Time Camera] | Journeys | Saved
/// Plus the breathing Time Orb floating beside it.
class GlassBottomNavPill extends StatelessWidget {
  const GlassBottomNavPill({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
    required this.onOpenCamera,
    required this.onOpenGuide,
    required this.reduceEffects,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onOpenCamera;
  final VoidCallback onOpenGuide;
  final bool reduceEffects;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 76,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: [
                    GlassSurface(
                      enableBlur: !reduceEffects,
                      blurSigma: 18,
                      borderRadius: AppRadii.pillBorder,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _NavItem(
                            icon: Icons.explore_rounded,
                            label: 'Discover',
                            selected: selectedIndex == 0,
                            onTap: () => onSelectTab(0),
                          ),
                          _NavItem(
                            icon: Icons.map_rounded,
                            label: 'Map',
                            selected: selectedIndex == 1,
                            onTap: () => onSelectTab(1),
                          ),
                          const SizedBox(width: 56),
                          _NavItem(
                            icon: Icons.route_rounded,
                            label: 'Journeys',
                            selected: selectedIndex == 2,
                            onTap: () => onSelectTab(2),
                          ),
                          _NavItem(
                            icon: Icons.bookmarks_rounded,
                            label: 'Saved',
                            selected: selectedIndex == 3,
                            onTap: () => onSelectTab(3),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      child: Semantics(
                        button: true,
                        label: 'Open Time Camera',
                        child: GestureDetector(
                          onTap: onOpenCamera,
                          child: Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.antiqueGold,
                                  Color(0xFFB68B46),
                                ],
                              ),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.55),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.antiqueGold.withValues(alpha: 0.42),
                                  blurRadius: 18,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.camera_enhance_rounded,
                              color: AppColors.midnightInk,
                              size: 26,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            TimeOrbButton(onTap: onOpenGuide, size: 52),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.antiqueGold : AppColors.textSecondary;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadii.pillBorder,
        child: SizedBox(
          width: 54,
          height: 48,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 21),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
