import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../core/theme/app_colors.dart';

class HorseStrokeAnimation extends StatefulWidget {
  const HorseStrokeAnimation({super.key});

  @override
  State<HorseStrokeAnimation> createState() => _HorseStrokeAnimationState();
}

class _HorseStrokeAnimationState extends State<HorseStrokeAnimation>
    with SingleTickerProviderStateMixin {
  static const _size = 180.0;
  static const _strokeCount = 3;
  static const _strokeWidth = 10.0;
  static final _strokes = [
    (
      'M 40 28 L 130 28 L 121 82',
      Path()
        ..moveTo(40, 28)
        ..lineTo(130, 28)
        ..lineTo(121, 82),
    ),
    (
      'M 43 52 L 35 96 L 153 96 Q 147 148 135 154 Q 129 156 119 149',
      Path()
        ..moveTo(43, 52)
        ..lineTo(35, 96)
        ..lineTo(153, 96)
        ..quadraticBezierTo(147, 148, 135, 154)
        ..quadraticBezierTo(129, 156, 119, 149),
    ),
    (
      'M 18 124 L 121 124',
      Path()
        ..moveTo(18, 124)
        ..lineTo(121, 124),
    ),
  ];
  static final _guide = _svg(
    AppColors.locked,
    _strokes.map((stroke) => stroke.$1),
    grid: true,
  );
  static final _foreground = [
    for (final (svg, path) in _strokes)
      (_svg(AppColors.indigo, [svg]), path.computeMetrics().single),
  ];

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
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final progress = _controller.value * _strokeCount;
        final stroke = progress.ceil().clamp(1, _strokeCount);
        return Column(
          children: [
            Semantics(
              label: 'Thứ tự nét của chữ 马',
              image: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox.square(
                  dimension: _size,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      SvgPicture.string(_guide, excludeFromSemantics: true),
                      for (final (index, (svg, metric)) in _foreground.indexed)
                        ClipPath(
                          clipper: _StrokeReveal(
                            metric,
                            (progress - index).clamp(0.0, 1.0),
                          ),
                          child: SvgPicture.string(
                            svg,
                            excludeFromSemantics: true,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Text('Nét $stroke/$_strokeCount'),
            const SizedBox(height: 8),
            LearningPrimaryButton(
              onPressed: () {
                if (reduceMotion) {
                  final next = _controller.isCompleted ? 1 : stroke + 1;
                  _controller.value = progress == 0
                      ? 1 / _strokeCount
                      : next / _strokeCount;
                } else {
                  _controller.forward(from: 0);
                }
              },
              icon: Icons.play_arrow_rounded,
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
