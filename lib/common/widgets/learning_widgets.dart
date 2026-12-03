import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/di/injector.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/services/pronunciation_service.dart';
import '../../shared/presentation/course/active_course_cubit.dart';
import '../../shared/presentation/bloc/learning_preview_cubit.dart';
import 'app_toast.dart';
import 'content_loading.dart';
import 'i_list_view.dart';
import 'learning_art.dart';
import 'learning_preview.dart';

export 'learning_art.dart';
export 'content_loading.dart' show SkeletonBlock;
export 'learning_preview.dart' show LearningPreview;

class LearningContent<T> extends StatelessWidget {
  const LearningContent.preview(
    this.blocks,
    this.children, {
    super.key,
    this.unavailable,
  });

  final List<SkeletonBlock> blocks;
  final Widget? unavailable;
  final List<Widget> Function(T data) children;

  @override
  Widget build(BuildContext context) => LearningPreviewBody<T>(
    blocks: blocks,
    unavailable: unavailable,
    builder: (data) {
      final items = children(data);
      return IListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: items.length,
        itemBuilder: (_, index) => items[index],
        separator: const SizedBox(height: 12),
      );
    },
  );
}

class LearningCard extends StatelessWidget {
  const LearningCard({
    super.key,
    required this.child,
    this.highlight = false,
    this.padding = const EdgeInsets.all(14),
    this.tint,
  });

  final Widget child;
  final bool highlight;
  final Color? tint;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Material(
    color: tint ?? (highlight ? AppColors.indigoSoft : AppColors.white),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.mediumRadius),
      side: BorderSide(
        color: highlight ? AppColors.indigo : AppColors.indigoSoft,
        width: 1.5,
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(padding: padding, child: child),
  );
}

class LearningHeading extends StatelessWidget {
  const LearningHeading(
    this.text, {
    super.key,
    this.centered = false,
    this.color = AppColors.indigoDark,
  });

  final Color color;

  final bool centered;

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: centered ? TextAlign.center : TextAlign.start,
    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
      color: color,
      fontWeight: FontWeight.w800,
    ),
  );
}

class LearningFooter<T> extends StatelessWidget {
  const LearningFooter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ready = context.select(
      (LearningPreviewCubit<T> cubit) => cubit.state.isSuccess,
    );
    if (!ready) return const SizedBox.shrink();
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: child,
    );
  }
}

class LearningProgress extends StatelessWidget {
  const LearningProgress({super.key, required this.value, required this.label});

  final double value;
  final String label;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    semanticsLabel: label,
    minHeight: 10,
    borderRadius: BorderRadius.circular(AppTheme.smallRadius),
    backgroundColor: AppColors.indigoSoft,
  );
}

class BookLogo extends StatelessWidget {
  const BookLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) =>
      LearningArt(size > 58 ? 'logo' : 'book', width: size, height: size);
}

class LearningChoice extends StatelessWidget {
  const LearningChoice({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.iconColor,
    this.leading,
    this.minHeight = 62,
    this.feedbackColor,
  });

  final String label;
  final String? subtitle;
  final IconData icon;
  final Color? iconColor;
  final Widget? leading;
  final double minHeight;
  final bool selected;
  final Color? feedbackColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected
        ? (feedbackColor?.withAlpha(28) ?? AppColors.indigoSoft)
        : AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.mediumRadius),
      side: BorderSide(
        color: selected
            ? (feedbackColor ?? AppColors.indigo)
            : AppColors.indigoSoft,
        width: 1.5,
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: ListTile(
        minTileHeight: minHeight,
        enabled: onTap != null,
        leading: leading ?? Icon(icon, color: iconColor ?? AppColors.indigo),
        title: Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
        trailing: Icon(
          selected ? LucideIcons.circleDot : LucideIcons.circle,
          color: selected
              ? (feedbackColor ?? AppColors.indigo)
              : AppColors.textSecondary,
        ),
        onTap: onTap,
      ),
    ),
  );
}

class PronunciationButton extends StatelessWidget {
  const PronunciationButton({
    super.key,
    required this.text,
    required this.locale,
    this.size = 42,
    this.tooltip = 'Nghe phát âm',
    this.label,
  });

  final String text;
  final String locale;
  final String tooltip;
  final String? label;
  final double size;

  Future<void> _play(BuildContext context) async {
    final preferences = context.read<ActiveCourseCubit>();
    if (!preferences.preferences.settings.sound) return;
    if (await sl<PronunciationService>().speak(text, locale)) return;
    if (!context.mounted || !preferences.preferences.settings.sound) return;
    AppToast.warning('Thiết bị chưa có giọng đọc cho ngôn ngữ này.');
  }

  @override
  Widget build(BuildContext context) {
    if (label case final text?) {
      return Tooltip(
        message: tooltip,
        child: OutlinedButton.icon(
          onPressed: () => _play(context),
          icon: const Icon(LucideIcons.play, size: 15),
          label: Text(text),
        ),
      );
    }
    return IconButton(
      tooltip: tooltip,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.indigoSoft,
        fixedSize: Size.square(size),
        minimumSize: Size.square(size),
        padding: EdgeInsets.zero,
      ),
      onPressed: () => _play(context),
      icon: const Icon(LucideIcons.volume2, color: AppColors.indigo),
    );
  }
}

class LearningBrand extends StatelessWidget {
  const LearningBrand({super.key, this.title = 'Ham Học'});

  final String title;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      const BookLogo(size: 36),
      const SizedBox(width: 9),
      Flexible(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.indigoDark,
            fontWeight: FontWeight.w800,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

class LearningChip extends StatelessWidget {
  const LearningChip(
    this.label, {
    super.key,
    this.backgroundColor = AppColors.indigoSoft,
  });

  final String label;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(AppTheme.largeRadius),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: AppColors.indigoDark,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class LearningIllustration extends StatelessWidget {
  const LearningIllustration({
    super.key,
    required this.icon,
    this.size = 90,
    this.color = AppColors.indigo,
  });

  final IconData icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.indigoSoft,
        borderRadius: BorderRadius.circular(AppTheme.largeRadius),
      ),
      child: Icon(icon, size: size * .65, color: color),
    ),
  );
}

class LearningStep extends StatelessWidget {
  const LearningStep({super.key, required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: LearningProgress(
          value: step / totalSteps,
          label: 'Bước $step/$totalSteps',
        ),
      ),
      const SizedBox(width: 12),
      LearningChip('Bước $step/$totalSteps'),
    ],
  );
}

class LearningSessionBar extends StatelessWidget {
  const LearningSessionBar({
    super.key,
    required this.onClose,
    this.value = .36,
    this.hearts = 5,
  });

  final VoidCallback onClose;
  final double value;
  final int hearts;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(
        onPressed: onClose,
        tooltip: 'Đóng bài học',
        icon: const Icon(LucideIcons.x, color: AppColors.indigoDark),
        style: IconButton.styleFrom(
          backgroundColor: AppColors.indigoSoft,
          minimumSize: const Size.square(38),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: LearningProgress(value: value, label: 'Tiến độ bài học'),
      ),
      const SizedBox(width: 12),
      Flexible(
        child: Semantics(
          label: '$hearts tim',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              for (var index = 0; index < hearts; index++)
                const Flexible(
                  child: LearningArt('heart', width: 21, height: 22),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

class LearningIntro extends StatelessWidget {
  const LearningIntro({
    super.key,
    required this.title,
    required this.art,
    this.subtitle,
    this.tag,
  });

  final String title;
  final String art;
  final String? subtitle;
  final String? tag;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (tag case final text?) ...[
              LearningChip(text),
              const SizedBox(height: 7),
            ],
            LearningHeading(title),
            if (subtitle case final text?) ...[
              const SizedBox(height: 5),
              Text(
                text,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
      const SizedBox(width: 8),
      LearningArt(art, width: 106, height: 97),
    ],
  );
}
