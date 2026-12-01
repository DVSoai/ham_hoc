import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/di/injector.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/services/pronunciation_service.dart';
import '../../shared/presentation/bloc/learning_preview_cubit.dart';
import 'app_toast.dart';
import 'content_loading.dart';
import 'i_list_view.dart';
import 'learning_preview.dart';

export 'content_loading.dart' show SkeletonBlock;
export 'learning_preview.dart' show LearningPreview;

class LearningContent<T> extends StatelessWidget {
  const LearningContent.preview(this.blocks, this.children, {super.key});

  final List<SkeletonBlock> blocks;
  final List<Widget> Function(T data) children;

  @override
  Widget build(BuildContext context) => LearningPreviewBody<T>(
    blocks: blocks,
    builder: (data) {
      final items = children(data);
      return IListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: items.length,
        itemBuilder: (_, index) => items[index],
        separator: const SizedBox(height: 14),
      );
    },
  );
}

class LearningCard extends StatelessWidget {
  const LearningCard({
    super.key,
    required this.child,
    this.highlight = false,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final bool highlight;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Material(
    color: highlight ? AppColors.indigoSoft : AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.mediumRadius),
      side: BorderSide(color: highlight ? AppColors.indigo : AppColors.locked),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(padding: padding, child: child),
  );
}

class LearningHeading extends StatelessWidget {
  const LearningHeading(this.text, {super.key, this.centered = false});

  final bool centered;

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: centered ? TextAlign.center : TextAlign.start,
    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
      color: AppColors.text,
      fontWeight: FontWeight.w700,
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
    minHeight: 8,
    borderRadius: BorderRadius.circular(AppTheme.smallRadius),
    backgroundColor: AppColors.locked,
  );
}

class BookLogo extends StatelessWidget {
  const BookLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.indigo,
        borderRadius: BorderRadius.circular(AppTheme.largeRadius),
      ),
      child: Icon(
        Icons.menu_book_rounded,
        size: size * .55,
        color: AppColors.white,
      ),
    ),
  );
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
  });

  final String label;
  final String? subtitle;
  final IconData icon;
  final Color? iconColor;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.indigoSoft : AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.mediumRadius),
      side: BorderSide(color: selected ? AppColors.indigo : AppColors.locked),
    ),
    clipBehavior: Clip.antiAlias,
    child: Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? AppColors.indigo),
        title: Text(label),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
          color: selected ? AppColors.indigo : AppColors.textSecondary,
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
    this.locale = 'ko-KR',
  });

  final String text;
  final String locale;

  Future<void> _play(BuildContext context) async {
    if (await sl<PronunciationService>().speak(text, locale)) return;
    if (!context.mounted) return;
    AppToast.warning('Thiết bị chưa có giọng đọc cho ngôn ngữ này.');
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: 'Nghe phát âm',
    onPressed: () => _play(context),
    icon: const Icon(Icons.volume_up_rounded, color: AppColors.indigo),
  );
}

class LearningBrand extends StatelessWidget {
  const LearningBrand({super.key});

  @override
  Widget build(BuildContext context) => const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      BookLogo(size: 34),
      SizedBox(width: 8),
      Flexible(child: Text('Ham Học', overflow: TextOverflow.ellipsis)),
    ],
  );
}

class LearningChip extends StatelessWidget {
  const LearningChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.indigoSoft,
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
