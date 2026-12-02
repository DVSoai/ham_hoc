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
      child: switch (course.bannerAsset) {
        final asset? => LearningArt(asset, fit: BoxFit.cover),
        null => ColoredBox(color: course.color.withAlpha(24)),
      },
    ),
  );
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
            '${context.select((ActiveCourseCubit cubit) => cubit.state.streakDays)}',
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
