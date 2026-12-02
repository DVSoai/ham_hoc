import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/router/app_router.dart';
import '../../core/base/screen/base_app_bar.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/domain/entities/course.dart';
import '../../shared/presentation/course/active_course_cubit.dart';
import '../../shared/presentation/course/course_style.dart';
import 'learning_widgets.dart';

class CourseFlagChip extends StatelessWidget {
  const CourseFlagChip(this.course, {super.key, this.onTap});

  final Course course;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final flag = LearningFlag(course.flag, size: 26);
    final border = BorderSide(color: course.color);
    final background = course.color.withAlpha(16);
    return Align(
      alignment: Alignment.centerLeft,
      child: onTap == null
          ? Chip(
              avatar: flag,
              label: Text(course.label),
              side: border,
              backgroundColor: background,
            )
          : ActionChip(
              avatar: flag,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 5,
                children: [
                  Text(course.label),
                  Icon(LucideIcons.chevronDown, color: course.color, size: 16),
                ],
              ),
              side: border,
              backgroundColor: background,
              onPressed: onTap,
            ),
    );
  }
}

class CourseBanner extends StatelessWidget {
  const CourseBanner(this.course, {super.key});

  final Course course;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: AspectRatio(
      aspectRatio: 3.5,
      child: course == Course.korean
          ? const CustomPaint(
              painter: LearningLandscape(),
              child: Align(
                alignment: Alignment.bottomRight,
                child: LearningArt('korea', fit: BoxFit.contain),
              ),
            )
          : CustomPaint(painter: _Landmarks(course)),
    ),
  );
}

class _Landmarks extends CustomPainter {
  const _Landmarks(this.course);

  final Course course;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 400, size.height / 120);
    final paint = Paint();
    void rect(double x, double y, double w, double h, Color color) {
      canvas.drawRect(Rect.fromLTWH(x, y, w, h), paint..color = color);
    }

    void circle(double x, double y, double r, Color color) {
      canvas.drawCircle(Offset(x, y), r, paint..color = color);
    }

    void polygon(List<Offset> points, Color color) {
      final path = Path()..addPolygon(points, true);
      canvas.drawPath(path, paint..color = color);
    }

    rect(0, 0, 400, 120, AppColors.english.withAlpha(92));
    for (final x in [90.0, 159.0, 291.0]) {
      circle(x, 22, 10, AppColors.white.withAlpha(206));
      circle(x + 12, 27, 7, AppColors.white.withAlpha(206));
      circle(x - 11, 27, 7, AppColors.white.withAlpha(206));
    }
    rect(0, 94, 400, 26, AppColors.english);
    if (course == Course.english) {
      final wheel = Offset(330, 61);
      canvas.drawCircle(
        wheel,
        36,
        paint
          ..color = AppColors.indigoDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      for (var index = 0; index < 12; index++) {
        final angle = index * math.pi / 6;
        final rim = wheel + Offset(math.cos(angle), math.sin(angle)) * 36;
        canvas.drawLine(wheel, rim, paint..strokeWidth = .7);
        canvas.drawCircle(rim, 2, paint);
      }
      paint.style = PaintingStyle.fill;
      for (final x in [54.0, 81.0, 108.0, 135.0, 162.0, 189.0]) {
        rect(x, 62, 24, 33, AppColors.streak);
        polygon([
          Offset(x, 62),
          Offset(x + 12, 48),
          Offset(x + 24, 62),
        ], AppColors.text);
        rect(x + 9, 69, 5, 18, AppColors.text);
      }
      rect(218, 33, 23, 62, AppColors.streak);
      polygon(const [
        Offset(215, 34),
        Offset(229, 8),
        Offset(244, 34),
      ], AppColors.text);
      circle(229, 46, 8, AppColors.white);
      rect(228, 41, 2, 6, AppColors.text);
      rect(228, 46, 5, 2, AppColors.text);
      rect(268, 79, 42, 18, AppColors.chinese);
      for (final x in [272.0, 282.0, 292.0, 302.0]) {
        rect(x, 81, 6, 5, AppColors.white);
        rect(x, 88, 6, 4, AppColors.white);
      }
      circle(276, 97, 4, AppColors.text);
      circle(301, 97, 4, AppColors.text);
      rect(0, 101, 400, 4, AppColors.streak);
    } else {
      polygon(const [
        Offset(0, 95),
        Offset(62, 58),
        Offset(119, 81),
        Offset(190, 43),
        Offset(250, 78),
        Offset(301, 48),
        Offset(400, 93),
        Offset(400, 106),
        Offset(0, 106),
      ], AppColors.success.withAlpha(125));
      polygon(const [
        Offset(0, 101),
        Offset(68, 82),
        Offset(133, 99),
        Offset(228, 68),
        Offset(281, 89),
        Offset(400, 94),
        Offset(400, 112),
        Offset(0, 112),
      ], AppColors.success);
      final wall = Path()
        ..moveTo(56, 100)
        ..cubicTo(112, 100, 151, 57, 196, 60)
        ..quadraticBezierTo(223, 62, 236, 43);
      canvas.drawPath(
        wall,
        paint
          ..color = AppColors.streak
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7,
      );
      paint.style = PaintingStyle.fill;
      for (final point in const [
        Offset(105, 84),
        Offset(176, 56),
        Offset(224, 42),
      ]) {
        rect(point.dx, point.dy - 10, 17, 14, AppColors.xp);
        for (var i = 0; i < 3; i++) {
          rect(point.dx + i * 6, point.dy - 13, 4, 4, AppColors.xp);
        }
        rect(point.dx + 7, point.dy - 4, 4, 8, AppColors.text);
      }
      for (final floor in [90.0, 63.0, 39.0]) {
        final width = floor == 90
            ? 82.0
            : floor == 63
            ? 65.0
            : 46.0;
        rect(326 - width / 2, floor - 12, width, 18, AppColors.chinese);
        polygon([
          Offset(326 - width / 2 - 9, floor - 10),
          Offset(326, floor - 30),
          Offset(326 + width / 2 + 9, floor - 10),
        ], AppColors.text);
        rect(318, floor - 9, 16, 15, AppColors.streak);
      }
      for (final point in const [
        Offset(22, 17),
        Offset(42, 12),
        Offset(12, 32),
        Offset(55, 24),
        Offset(35, 34),
      ]) {
        circle(point.dx, point.dy, 11, AppColors.korean);
      }
    }
    for (final point in const [
      Offset(10, 99),
      Offset(27, 107),
      Offset(51, 103),
      Offset(358, 106),
      Offset(382, 99),
      Offset(397, 108),
    ]) {
      circle(point.dx, point.dy, 11, AppColors.success);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Landmarks oldDelegate) => oldDelegate.course != course;
}

class SoundGroup extends StatelessWidget {
  const SoundGroup({
    super.key,
    required this.title,
    required this.samples,
    required this.locale,
    required this.children,
    this.accent = AppColors.indigo,
    this.icon = LucideIcons.audioLines,
  });

  final String title;
  final Iterable<String> samples;
  final String locale;
  final List<Widget> children;
  final Color accent;
  final IconData icon;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Row(
          children: [
            Icon(icon, color: accent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            PronunciationButton(
              text: samples.join(locale == 'zh-CN' ? '。' : '. '),
              locale: locale,
              tooltip: 'Nghe toàn bộ: $title',
              label: 'Nghe toàn bộ',
            ),
          ],
        ),
        ...children,
      ],
    ),
  );
}

class SoundGrid extends StatelessWidget {
  const SoundGrid({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const gap = 6.0;
      final minWidth = 82 * MediaQuery.textScalerOf(context).scale(1);
      final columns = ((constraints.maxWidth + gap) / (minWidth + gap))
          .floor()
          .clamp(1, 5);
      final width = (constraints.maxWidth - (columns - 1) * gap) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final child in children) SizedBox(width: width, child: child),
        ],
      );
    },
  );
}

class SoundCell extends StatelessWidget {
  const SoundCell({
    super.key,
    required this.symbol,
    required this.audio,
    required this.locale,
    required this.accent,
    this.caption,
    this.detail,
    this.fontFamily = 'Noto Sans',
  });

  final String symbol;
  final String audio;
  final String locale;
  final Color accent;
  final String? caption;
  final String? detail;
  final String fontFamily;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: accent.withAlpha(23),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
      child: Column(
        children: [
          Text(
            symbol,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          if (detail case final detail?) Text(detail),
          if (caption case final caption?)
            Text(caption, textAlign: TextAlign.center),
          PronunciationButton(
            text: audio,
            locale: locale,
            size: 44,
            tooltip: 'Nghe $symbol',
          ),
        ],
      ),
    ),
  );
}

class ReferenceHeader extends StatelessWidget {
  const ReferenceHeader(this.course, this.title, {super.key, this.onBack});

  final Course course;
  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      CourseFlagChip(course),
      Row(
        children: [
          if (onBack != null)
            IconButton(
              onPressed: onBack,
              tooltip: 'Quay lại',
              icon: const Icon(LucideIcons.chevronLeft),
            ),
          Expanded(child: LearningHeading(title)),
        ],
      ),
      CourseBanner(course),
    ],
  );
}

class CourseReferenceAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CourseReferenceAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => BaseAppBar(
    showLeading: false,
    centerTitle: false,
    customTitle: const LearningBrand(),
    actions: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Chip(
          avatar: const Icon(LucideIcons.flame, color: AppColors.streak),
          label: Text(
            '${context.select((ActiveCourseCubit cubit) => cubit.preferences.statistics.streakDays)}',
          ),
        ),
      ),
      IconButton(
        tooltip: 'Cài đặt thông báo',
        icon: const Icon(LucideIcons.bell),
        onPressed: () => context.router.root.push(const SettingsRoute()),
      ),
    ],
  );
}
