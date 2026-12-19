import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// Displays heritage photography with natural untouched colors (never tinted!).
/// Includes progressive loading placeholder and designed error fallback.
class HeritageImage extends StatelessWidget {
  const HeritageImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.width,
    this.height,
    this.semanticLabel,
  });

  final String url;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final img = CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      httpHeaders: const {
        'User-Agent': AppConfig.osmUserAgent,
      },
      placeholder: (context, _) => Container(
        width: width,
        height: height,
        color: AppColors.obsidian,
        child: const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.antiqueGold,
            ),
          ),
        ),
      ),
      errorWidget: (context, _, _) => Container(
        width: width,
        height: height,
        color: AppColors.obsidian,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.account_balance_outlined,
              color: AppColors.antiqueGold.withValues(alpha: 0.7),
              size: 28,
            ),
            const SizedBox(height: 6),
            Text(
              'Image unavailable offline',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );

    final wrapped = borderRadius != null
        ? ClipRRect(borderRadius: borderRadius!, child: img)
        : img;

    return semanticLabel != null
        ? Semantics(image: true, label: semanticLabel, child: wrapped)
        : wrapped;
  }
}
