import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class EvidenceRail extends StatelessWidget {
  const EvidenceRail({
    required this.assetPaths,
    required this.chargeId,
    required this.bookingId,
    super.key,
  });

  final List<String> assetPaths;
  final String chargeId;
  final String bookingId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    if (assetPaths.isEmpty) {
      return Text(
        localizations.noEvidenceMessage,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      );
    }

    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: assetPaths.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppTokens.space12),
        itemBuilder: (context, index) {
          final path = assetPaths[index];
          final label = localizations.viewEvidenceSemantics(
            index + 1,
            assetPaths.length,
          );
          return Semantics(
            button: true,
            label: label,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppTokens.radius12),
                onTap: () async {
                  await context.read<AnalyticsService>().trackSafely(
                    AnalyticsEvent(
                      type: AnalyticsEventType.evidenceOpened,
                      chargeId: chargeId,
                      bookingId: bookingId,
                      occurredAt: context.read<AppClock>().now(),
                      sourceRoute: '/charges/$chargeId',
                    ),
                  );
                  if (context.mounted) {
                    await showEvidenceViewer(
                      context,
                      assetPaths: assetPaths,
                      initialIndex: index,
                    );
                  }
                },
                child: Hero(
                  tag: 'evidence-$path',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppTokens.radius12),
                    child: Image.asset(
                      path,
                      width: 160,
                      height: 132,
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                      errorBuilder: (context, error, stackTrace) =>
                          _EvidenceUnavailable(
                            label: localizations
                                .evidenceImageUnavailableSemantics(
                                  index + 1,
                                  assetPaths.length,
                                ),
                            width: 160,
                            height: 132,
                          ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

Future<void> showEvidenceViewer(
  BuildContext context, {
  required List<String> assetPaths,
  required int initialIndex,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black,
    transitionDuration: AppTokens.motionStandard,
    pageBuilder: (context, animation, secondaryAnimation) =>
        EvidenceViewer(assetPaths: assetPaths, initialIndex: initialIndex),
    transitionBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

class EvidenceViewer extends StatefulWidget {
  const EvidenceViewer({
    required this.assetPaths,
    required this.initialIndex,
    super.key,
  });

  final List<String> assetPaths;
  final int initialIndex;

  @override
  State<EvidenceViewer> createState() => _EvidenceViewerState();
}

class _EvidenceViewerState extends State<EvidenceViewer> {
  late int _index;
  final TransformationController _transformation = TransformationController();
  TapDownDetails? _lastTapDown;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  @override
  void dispose() {
    _transformation.dispose();
    super.dispose();
  }

  /// Pinch zoom works natively on touch screens; double tap (or double click
  /// with a mouse on web) toggles between fitted and 2.5x around the pointer.
  void _toggleZoom() {
    if (!_transformation.value.isIdentity()) {
      _transformation.value = Matrix4.identity();
      return;
    }
    const scale = 2.5;
    final position = _lastTapDown?.localPosition ?? Offset.zero;
    _transformation.value = Matrix4.identity()
      ..translateByDouble(
        -position.dx * (scale - 1),
        -position.dy * (scale - 1),
        0,
        1,
      )
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final path = widget.assetPaths[_index];
    final imageLabel = localizations.evidenceImageSemantics(
      _index + 1,
      widget.assetPaths.length,
    );
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
          _next();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
          _previous();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.escape) {
          Navigator.of(context).pop();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Material(
        color: Colors.black,
        child: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: Hero(
                  tag: 'evidence-$path',
                  child: GestureDetector(
                    onDoubleTapDown: (details) => _lastTapDown = details,
                    onDoubleTap: _toggleZoom,
                    child: InteractiveViewer(
                      key: ValueKey(path),
                      transformationController: _transformation,
                      minScale: 1,
                      maxScale: 4,
                      child: Image.asset(
                        path,
                        fit: BoxFit.contain,
                        semanticLabel: imageLabel,
                        errorBuilder: (context, error, stackTrace) =>
                            _EvidenceUnavailable(
                              label: localizations
                                  .evidenceImageUnavailableSemantics(
                                    _index + 1,
                                    widget.assetPaths.length,
                                  ),
                              width: 240,
                              height: 180,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: AppTokens.space8,
                right: AppTokens.space8,
                child: Semantics(
                  button: true,
                  label: localizations.closeEvidenceViewerSemantics,
                  excludeSemantics: true,
                  child: IconButton.filled(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ),
              ),
              if (widget.assetPaths.length > 1) ...[
                Positioned(
                  left: AppTokens.space8,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: IconButton.filledTonal(
                      tooltip: localizations.previousEvidenceAction,
                      onPressed: _previous,
                      icon: const Icon(Icons.chevron_left_rounded),
                    ),
                  ),
                ),
                Positioned(
                  right: AppTokens.space8,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: IconButton.filledTonal(
                      tooltip: localizations.nextEvidenceAction,
                      onPressed: _next,
                      icon: const Icon(Icons.chevron_right_rounded),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _next() {
    _transformation.value = Matrix4.identity();
    setState(() => _index = (_index + 1) % widget.assetPaths.length);
  }

  void _previous() {
    _transformation.value = Matrix4.identity();
    setState(
      () => _index =
          (_index - 1 + widget.assetPaths.length) % widget.assetPaths.length,
    );
  }
}

class _EvidenceUnavailable extends StatelessWidget {
  const _EvidenceUnavailable({
    required this.label,
    required this.width,
    required this.height,
  });

  final String label;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      image: true,
      label: label,
      excludeSemantics: true,
      child: Container(
        width: width,
        height: height,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: Icon(
          Icons.broken_image_outlined,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
