import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';

class LearningArt extends StatelessWidget {
  const LearningArt(
    this.name, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.placeholder,
  });

  final String name;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/design/$name.webp',
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    excludeFromSemantics: true,
    frameBuilder: placeholder == null
        ? null
        : (_, child, frame, synchronous) =>
              synchronous || frame != null ? child : placeholder!,
    errorBuilder: (context, error, stack) =>
        _missingAsset(context, name, error, stack),
  );
}

class LearningFlag extends StatelessWidget {
  const LearningFlag(this.country, {super.key, this.size = 42});

  final String country;
  final double size;

  @override
  Widget build(BuildContext context) => ClipOval(
    child: Image.asset(
      'assets/images/flags/$country.png',
      width: size,
      height: size,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      errorBuilder: (context, error, stack) =>
          _missingAsset(context, country, error, stack),
    ),
  );
}

class LearningWaves extends CustomPainter {
  const LearningWaves();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()..color = AppColors.indigoSoft;
    canvas.drawPath(
      Path()
        ..lineTo(w, 0)
        ..lineTo(w, 38)
        ..cubicTo(w * .76, 31, w * .66, -28, w * .4, 25)
        ..cubicTo(w * .22, 70, w * .12, 84, 0, 66)
        ..close(),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, h - 25)
        ..cubicTo(w * .26, h - 59, w * .39, h + 17, w * .69, h - 18)
        ..cubicTo(w * .84, h - 35, w * .91, h - 39, w, h - 21)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close(),
      paint,
    );
  }

  @override
  bool shouldRepaint(LearningWaves oldDelegate) => false;
}

class LearningLandscape extends CustomPainter {
  const LearningLandscape({this.showTorii = true});

  final bool showTorii;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 400, size.height / 300);
    final paint = Paint()..color = AppColors.indigoSoft;
    canvas.drawPath(
      Path()
        ..moveTo(0, 212)
        ..quadraticBezierTo(73, 88, 137, 125)
        ..quadraticBezierTo(176, 150, 218, 112)
        ..quadraticBezierTo(303, 50, 400, 146)
        ..lineTo(400, 300)
        ..lineTo(0, 300)
        ..close(),
      paint,
    );
    paint.color = AppColors.indigo.withAlpha(73);
    canvas.drawPath(
      Path()
        ..moveTo(0, 225)
        ..lineTo(44, 176)
        ..lineTo(75, 201)
        ..lineTo(135, 158)
        ..lineTo(209, 217)
        ..lineTo(304, 112)
        ..lineTo(400, 225)
        ..lineTo(400, 300)
        ..lineTo(0, 300)
        ..close(),
      paint,
    );
    paint.color = AppColors.success.withAlpha(81);
    canvas.drawPath(
      Path()
        ..moveTo(0, 269)
        ..quadraticBezierTo(100, 202, 201, 251)
        ..quadraticBezierTo(301, 283, 400, 221)
        ..lineTo(400, 300)
        ..lineTo(0, 300)
        ..close(),
      paint,
    );
    // A lighter hill separates the foreground foliage from the mountain line.
    paint.color = AppColors.success.withAlpha(68);
    canvas.drawPath(
      Path()
        ..moveTo(0, 283)
        ..quadraticBezierTo(93, 250, 191, 281)
        ..quadraticBezierTo(284, 297, 400, 235)
        ..lineTo(400, 300)
        ..lineTo(0, 300)
        ..close(),
      paint,
    );
    paint.color = AppColors.success.withAlpha(144);
    for (final tree in const [
      Offset(12, 282),
      Offset(26, 275),
      Offset(40, 284),
      Offset(347, 272),
      Offset(362, 256),
      Offset(376, 264),
      Offset(391, 250),
    ]) {
      canvas.drawCircle(tree, 9, paint);
      canvas.drawRect(
        Rect.fromCenter(center: tree.translate(0, 11), width: 2, height: 11),
        paint,
      );
    }
    if (showTorii) {
      paint.color = AppColors.chinese;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(29, 150, 70, 5),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.drawRect(const Rect.fromLTWH(37, 163, 56, 4), paint);
      canvas.drawRect(const Rect.fromLTWH(44, 151, 4, 34), paint);
      canvas.drawRect(const Rect.fromLTWH(80, 151, 4, 40), paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(LearningLandscape oldDelegate) =>
      showTorii != oldDelegate.showTorii;
}

Widget _missingAsset(
  BuildContext context,
  String name,
  Object error,
  StackTrace? stack,
) {
  assert(() {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        context: ErrorDescription('loading learning image "$name"'),
      ),
    );
    return true;
  }());
  return const Icon(LucideIcons.imageOff, color: AppColors.textSecondary);
}
