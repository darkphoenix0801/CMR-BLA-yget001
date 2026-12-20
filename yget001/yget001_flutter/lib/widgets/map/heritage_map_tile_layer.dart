import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import '../../core/theme/app_tokens.dart';

/// Shared OpenStreetMap tile layer styled with the selected Footsteps of Time
/// map palette (`midnight`, `parchment`, or `classic`).
class HeritageMapTileLayer extends StatelessWidget {
  const HeritageMapTileLayer({super.key, required this.style});

  final String style;

  @override
  Widget build(BuildContext context) {
    final tileLayer = TileLayer(
      urlTemplate: AppConfig.osmTileUrl,
      userAgentPackageName: 'org.footstepsoftime.app',
    );
    final matrix = AppConfig.mapColorMatrixForStyle(style);
    if (matrix == null) return tileLayer;
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(matrix),
      child: tileLayer,
    );
  }
}
