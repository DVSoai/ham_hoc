import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Nền chung bọc ngoài [BaseScreen]: màu/gradient/ảnh nền, chạm ra ngoài để
/// ẩn bàn phím.
///
/// ```dart
/// AppBackground(
///   child: BaseScreen(
///     scaffoldBuilder: () => BaseScaffold(configs: BaseScaffoldConfigs(...)),
///   ),
/// )
/// ```
class AppBackground extends StatelessWidget {
  final Widget child;
  final Color color;
  final Gradient? gradient;
  final CustomPainter? backgroundPainter;

  /// Đường dẫn asset ảnh nền, ví dụ `assets/images/bg_home.png`.
  final String? image;
  final BoxFit imageFit;

  /// Chạm vào vùng trống để ẩn bàn phím.
  final bool unfocusOnTap;

  const AppBackground({
    super.key,
    required this.child,
    this.color = AppColors.background,
    this.gradient,
    this.backgroundPainter,
    this.image,
    this.imageFit = BoxFit.cover,
    this.unfocusOnTap = true,
  });

  @override
  Widget build(BuildContext context) {
    final background = DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        gradient: gradient,
        image: image == null
            ? null
            : DecorationImage(image: AssetImage(image!), fit: imageFit),
      ),
      child: backgroundPainter == null
          ? child
          : CustomPaint(painter: backgroundPainter, child: child),
    );

    if (!unfocusOnTap) return background;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: background,
    );
  }
}
