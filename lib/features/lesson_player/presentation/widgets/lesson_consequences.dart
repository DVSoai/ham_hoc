import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';

Future<void> showLessonFeedback(
  BuildContext context, {
  required bool correct,
  required String answer,
  required String explanation,
  bool awardPerAnswer = true,
  bool nearCorrect = false,
}) => showModalBottomSheet<void>(
  context: context,
  isDismissible: false,
  enableDrag: false,
  showDragHandle: true,
  builder: (context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Icon(
            correct ? LucideIcons.circleCheck : LucideIcons.circleX,
            color: correct ? AppColors.success : AppColors.error,
            size: 66,
          ),
          LearningHeading(
            nearCorrect
                ? 'Gần đúng — chú ý chính tả'
                : (correct ? 'Chính xác!' : 'Đáp án đúng là…'),
            centered: true,
            color: correct ? AppColors.success : AppColors.error,
          ),
          if (correct && awardPerAnswer)
            const Center(child: LearningChip('+10 XP')),
          if (!correct) ...[
            LearningCard(
              tint: AppColors.success.withAlpha(28),
              child: Text(
                answer,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            if (explanation.isNotEmpty)
              Text(explanation, textAlign: TextAlign.center),
          ],
          LearningPrimaryButton(
            label: 'Tiếp tục',
            showArrow: false,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    ),
  ),
);

Future<bool> confirmLeavingLesson(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Đóng',
                  icon: const Icon(LucideIcons.x),
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
              const LearningArt('leave_lesson', height: 109),
              const LearningHeading('Thoát bài học?', centered: true),
              const Text(
                'Tiến độ bài này sẽ không được lưu.',
                textAlign: TextAlign.center,
              ),
              LearningButtonRow(
                secondary: LearningSecondaryButton(
                  label: 'Thoát',
                  onPressed: () => Navigator.of(context).pop(true),
                ),
                primary: LearningPrimaryButton(
                  label: 'Tiếp tục học',
                  showArrow: false,
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
            ],
          ),
        ),
      ),
    ) ??
    false;

class OutOfHeartsPanel extends StatelessWidget {
  const OutOfHeartsPanel({
    super.key,
    required this.gems,
    required this.cost,
    required this.buy,
    required this.review,
    required this.exit,
  });

  final int gems;
  final int cost;
  final VoidCallback buy;
  final VoidCallback review;
  final VoidCallback exit;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        const LearningArt('out_of_hearts', height: 154),
        const LearningHeading(
          'Hết tim rồi!',
          centered: true,
          color: AppColors.error,
        ),
        const Text(
          'Bạn đã dùng hết 5 tim. Hãy chọn một cách để tiếp tục học nhé!',
          textAlign: TextAlign.center,
        ),
        const Center(child: LearningChip('0 / 5 tim')),
        LearningActionTile(
          label: 'Mua thêm tim',
          subtitle: 'Dùng $cost gem để nhận 5 tim. Bạn có $gems gem.',
          icon: LucideIcons.gem,
          onTap: buy,
        ),
        LearningActionTile(
          label: 'Ôn tập để hồi tim',
          subtitle: 'Hoàn thành bài ôn tập để nhận 5 tim.',
          icon: LucideIcons.rotateCw,
          onTap: review,
        ),
        LearningActionTile(
          label: 'Thoát bài học',
          subtitle: 'Quay lại màn trước.',
          icon: LucideIcons.logOut,
          onTap: exit,
        ),
      ],
    ),
  );
}
