import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_parsing/path_parsing.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/writing_content.dart';

class HorseStrokeAnimation extends StatefulWidget {
  const HorseStrokeAnimation({
    super.key,
    required this.character,
    required this.strokes,
  });

  final String character;
  final List<WritingStroke> strokes;

  @override
  State<HorseStrokeAnimation> createState() => _HorseStrokeAnimationState();
}

class _HorseStrokeAnimationState extends State<HorseStrokeAnimation>
    with SingleTickerProviderStateMixin {
  static const _size = 197.0;
  static const _strokeWidth = 10.0;

  late String _guide;
  late List<_StrokeLayer> _foreground;

  @override
  void initState() {
    super.initState();
    _prepareStrokes();
  }

  @override
  void didUpdateWidget(HorseStrokeAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.strokes != widget.strokes) {
      _controller.reset();
      _prepareStrokes();
    }
  }

  void _prepareStrokes() {
    _guide = _svg(
      AppColors.locked,
      widget.strokes.map((stroke) => stroke.svgPath),
      grid: true,
    );
    _foreground = [
      for (final stroke in widget.strokes)
        _StrokeLayer(
          svg: _svg(AppColors.indigo, [stroke.svgPath]),
          metric: _metricFor(stroke.svgPath),
        ),
    ];
  }

  ui.PathMetric _metricFor(String svgPath) {
    final proxy = _FlutterPathProxy();
    writeSvgPathDataToPath(svgPath, proxy);
    return proxy.path.computeMetrics().single;
  }

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2700),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static String _svg(
    Color color,
    Iterable<String> strokes, {
    bool grid = false,
  }) {
    final rgb = (color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0');
    return '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 180 180">
  ${grid ? '<path d="M 2 2 H 178 V 178 H 2 Z M 90 2 V 178 M 2 90 H 178 M 2 2 L 178 178 M 178 2 L 2 178" fill="none" stroke="#$rgb" stroke-width="1"/>' : ''}
  <g fill="none" stroke="#$rgb" stroke-width="$_strokeWidth" stroke-linecap="round" stroke-linejoin="round">
    ${strokes.map((stroke) => '<path d="$stroke"/>').join()}
  </g>
</svg>''';
  }

  @override
  Widget build(BuildContext context) {
    final strokeCount = _foreground.length;
    if (strokeCount == 0) return const SizedBox.shrink();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final progress = _controller.value * strokeCount;
        final stroke = progress.ceil().clamp(1, strokeCount);
        return Column(
          children: [
            Semantics(
              label: 'Thứ tự nét của chữ ${widget.character}',
              image: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox.square(
                  dimension: _size,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      SvgPicture.string(_guide, excludeFromSemantics: true),
                      for (final (index, layer) in _foreground.indexed)
                        ClipPath(
                          clipper: _StrokeReveal(
                            layer.metric,
                            (progress - index).clamp(0.0, 1.0),
                          ),
                          child: SvgPicture.string(
                            layer.svg,
                            excludeFromSemantics: true,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Text('Nét $stroke/$strokeCount'),
            const SizedBox(height: 8),
            LearningPrimaryButton(
              onPressed: () {
                if (reduceMotion) {
                  final next = _controller.isCompleted ? 1 : stroke + 1;
                  _controller.value = progress == 0
                      ? 1 / strokeCount
                      : next / strokeCount;
                } else {
                  _controller.forward(from: 0);
                }
              },
              icon: LucideIcons.play,
              label: reduceMotion ? 'Hiện nét tiếp theo' : 'Xem thứ tự nét',
            ),
          ],
        );
      },
    );
  }
}

class _StrokeReveal extends CustomClipper<Path> {
  const _StrokeReveal(this.metric, this.progress);

  final ui.PathMetric metric;
  final double progress;

  @override
  Path getClip(Size size) {
    if (progress == 1) return Path()..addRect(Offset.zero & size);
    final clip = Path();
    final length = metric.length * progress;
    if (length == 0) return clip;

    // The overlapping circles follow the centerline while leaving the SVG
    // stroke itself responsible for the width, caps and joins.
    final segments = (length / 2).ceil();
    for (var step = 0; step <= segments; step++) {
      final point = metric.getTangentForOffset(length * step / segments);
      if (point != null) {
        clip.addOval(
          Rect.fromCircle(
            center: point.position,
            radius: _HorseStrokeAnimationState._strokeWidth / 2 + 1,
          ),
        );
      }
    }
    return clip;
  }

  @override
  bool shouldReclip(_StrokeReveal oldClipper) =>
      oldClipper.progress != progress || oldClipper.metric != metric;
}

final class _StrokeLayer {
  const _StrokeLayer({required this.svg, required this.metric});

  final String svg;
  final ui.PathMetric metric;
}

class _FlutterPathProxy implements PathProxy {
  final path = Path();

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x3,
    double y3,
  ) => path.cubicTo(x1, y1, x2, y2, x3, y3);

  @override
  void close() => path.close();
}

class WritingStrokePreview extends StatelessWidget {
  const WritingStrokePreview(this.svgPath, {super.key});
  final String svgPath;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    _HorseStrokeAnimationState._svg(AppColors.error, [svgPath]),
    width: 49,
    height: 49,
    excludeFromSemantics: true,
  );
}
