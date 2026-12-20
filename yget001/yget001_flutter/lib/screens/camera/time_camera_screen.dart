import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';

/// Screens 7 & 8: Time Camera & Time Reveal.
/// - Live camera preview with safe lifecycle disposal
/// - Mode A: Historical overlay with opacity slider
/// - Mode B: Side-by-side archival vs live preview
/// - Flash & camera lens switch where hardware supports it
/// - Graceful fallback message + comparison link when camera is unavailable (e.g. web/emulator/denied)
class TimeCameraScreen extends ConsumerStatefulWidget {
  const TimeCameraScreen({super.key, this.slug});

  final String? slug;

  @override
  ConsumerState<TimeCameraScreen> createState() => _TimeCameraScreenState();
}

class _TimeCameraScreenState extends ConsumerState<TimeCameraScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  int _camIdx = 0;
  bool _flashOn = false;
  bool _cameraReady = false;
  String? _cameraError;

  bool _timeRevealActive = false;
  bool _sideBySide = false;
  double _overlayOpacity = 0.55;
  int _selectedAssetIdx = 0;
  String? _captureStatus;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  Future<void> _initCamera([int index = 0]) async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _cameraReady = false;
            _cameraError =
                'No camera hardware detected on this device. Switching to archival comparison mode is available below.';
          });
        }
        return;
      }
      _camIdx = index % _cameras.length;
      await _controller?.dispose();
      final ctrl = CameraController(
        _cameras[_camIdx],
        ResolutionPreset.medium,
        enableAudio: false,
      );
      _controller = ctrl;
      await ctrl.initialize();
      if (mounted) {
        setState(() {
          _cameraReady = true;
          _cameraError = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _cameraReady = false;
          _cameraError =
              'Camera unavailable or permission denied ($e). Use Past / Present comparison instead.';
        });
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = _controller;
    if (state == AppLifecycleState.inactive) {
      if (ctrl != null) {
        _controller = null;
        _cameraReady = false;
        ctrl.dispose();
      }
    } else if (state == AppLifecycleState.resumed && ctrl == null) {
      _initCamera(_camIdx);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _toggleFlash() async {
    final ctrl = _controller;
    if (ctrl == null || !_cameraReady) return;
    try {
      _flashOn = !_flashOn;
      await ctrl.setFlashMode(_flashOn ? FlashMode.torch : FlashMode.off);
      setState(() {});
    } catch (_) {}
  }

  Future<void> _captureFrame() async {
    final ctrl = _controller;
    if (ctrl == null || !_cameraReady) return;
    try {
      final file = await ctrl.takePicture();
      HapticFeedback.lightImpact();
      if (mounted) {
        setState(() => _captureStatus = 'Captured preview frame: ${file.name}');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _captureStatus = 'Capture unavailable: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final targetSlug = widget.slug ?? 'charminar';
    final bundleAsync = ref.watch(placeBundleProvider(targetSlug));

    return Scaffold(
      backgroundColor: Colors.black,
      body: bundleAsync.when(
        data: (bundle) {
          final assets = bundle.assets;
          final asset = assets.isNotEmpty
              ? assets[_selectedAssetIdx.clamp(0, assets.length - 1)]
              : null;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Live camera or graceful fallback
              if (_cameraReady && _controller != null && !_sideBySide)
                CameraPreview(_controller!)
              else if (!_sideBySide)
                _CameraFallback(
                  message: _cameraError ?? 'Initializing camera…',
                  onOpenComparison: () =>
                      context.push('/comparison/$targetSlug'),
                ),

              // Mode A: Historical overlay
              if (_timeRevealActive && asset != null && !_sideBySide)
                IgnorePointer(
                  child: Opacity(
                    opacity: _overlayOpacity,
                    child: HeritageImage(
                      url: asset.imageUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

              // Mode B: Side-by-side comparison
              if (_sideBySide && asset != null)
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 70, 8, 175),
                    child: Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: AppRadii.mdBorder,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                HeritageImage(
                                  url: asset.imageUrl,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 8,
                                  left: 8,
                                  child: StatusBadgeChip(
                                    label: asset.yearLabel,
                                    color: AppColors.antiqueGold,
                                    compact: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: AppRadii.mdBorder,
                            child: _cameraReady && _controller != null
                                ? CameraPreview(_controller!)
                                : Container(
                                    color: AppColors.obsidian,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(12),
                                    child: Text(
                                      'Live camera preview unavailable',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Top chrome
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.55),
                        ),
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/discover');
                          }
                        },
                        icon: const Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassSurface(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          borderRadius: AppRadii.pillBorder,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                bundle.place.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                'Manual alignment guide — no auto-AR claim',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      if (_cameraReady) ...[
                        IconButton.filledTonal(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.55,
                            ),
                          ),
                          onPressed: _toggleFlash,
                          icon: Icon(
                            _flashOn
                                ? Icons.flash_on_rounded
                                : Icons.flash_off_rounded,
                            color: _flashOn
                                ? AppColors.antiqueGold
                                : Colors.white,
                          ),
                        ),
                        if (_cameras.length > 1)
                          IconButton.filledTonal(
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black.withValues(
                                alpha: 0.55,
                              ),
                            ),
                            onPressed: () => _initCamera(_camIdx + 1),
                            icon: const Icon(
                              Icons.flip_camera_android_rounded,
                              color: Colors.white,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),

              // Bottom controls
              Positioned(
                left: 12,
                right: 12,
                bottom: 16,
                child: SafeArea(
                  top: false,
                  child: GlassSurface(
                    enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
                    blurSigma: 14,
                    padding: const EdgeInsets.all(12),
                    borderRadius: AppRadii.lgBorder,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_captureStatus != null) ...[
                          Text(
                            _captureStatus!,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(color: AppColors.mutedTeal),
                          ),
                          const SizedBox(height: 6),
                        ],
                        // Period selector chips
                        if (assets.isNotEmpty)
                          SizedBox(
                            height: 34,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: assets.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 8),
                              itemBuilder: (context, i) => ChoiceChip(
                                label: Text(assets[i].yearLabel),
                                selected: _selectedAssetIdx == i,
                                onSelected: (_) {
                                  HapticFeedback.selectionClick();
                                  setState(() => _selectedAssetIdx = i);
                                },
                              ),
                            ),
                          ),
                        if (_timeRevealActive && !_sideBySide) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Text(
                                'Overlay',
                                style: TextStyle(fontSize: 12),
                              ),
                              Expanded(
                                child: Slider(
                                  value: _overlayOpacity,
                                  activeColor: AppColors.antiqueGold,
                                  onChanged: (v) =>
                                      setState(() => _overlayOpacity = v),
                                ),
                              ),
                              Text(
                                '${(_overlayOpacity * 100).round()}%',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton.icon(
                              onPressed: () =>
                                  setState(() => _sideBySide = !_sideBySide),
                              icon: Icon(
                                _sideBySide
                                    ? Icons.layers_rounded
                                    : Icons.view_column_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _sideBySide ? 'Overlay' : 'Side-by-Side',
                              ),
                            ),
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: _timeRevealActive
                                    ? AppColors.electricViolet
                                    : AppColors.antiqueGold,
                                foregroundColor: _timeRevealActive
                                    ? Colors.white
                                    : AppColors.midnightInk,
                              ),
                              onPressed: () {
                                HapticFeedback.mediumImpact();
                                setState(
                                  () => _timeRevealActive = !_timeRevealActive,
                                );
                              },
                              icon: const Icon(
                                Icons.auto_awesome_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _timeRevealActive
                                    ? 'Hide Reveal'
                                    : 'Time Reveal',
                              ),
                            ),
                            IconButton(
                              tooltip: _cameraReady
                                  ? 'Capture'
                                  : 'Open comparison',
                              onPressed: _cameraReady
                                  ? _captureFrame
                                  : () =>
                                        context.push('/comparison/$targetSlug'),
                              icon: Icon(
                                _cameraReady
                                    ? Icons.camera_rounded
                                    : Icons.compare_rounded,
                                color: AppColors.parchment,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.antiqueGold),
        ),
        error: (err, _) => _CameraFallback(
          message: 'Could not load monument overlay ($err).',
          onOpenComparison: () => context.push('/comparison/$targetSlug'),
        ),
      ),
    );
  }
}

class _CameraFallback extends StatelessWidget {
  const _CameraFallback({
    required this.message,
    required this.onOpenComparison,
  });

  final String message;
  final VoidCallback onOpenComparison;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.midnightInk,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(28),
      child: GlassSurface(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.no_photography_outlined,
              color: AppColors.antiqueGold,
              size: 42,
            ),
            const SizedBox(height: 12),
            Text(
              'Camera Unavailable',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: onOpenComparison,
              icon: const Icon(Icons.compare_rounded, size: 18),
              label: const Text('Open Past / Present Comparison'),
            ),
          ],
        ),
      ),
    );
  }
}
