import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/daily_goal_cubit.dart';

@RoutePage()
class DailyGoalPage extends StatelessWidget {
  const DailyGoalPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<DailyGoalCubit>(),
    child: BlocBuilder<DailyGoalCubit, DailyGoalState>(
      builder: (context, state) {
        final cubit = context.read<DailyGoalCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent.preview(
                  const [
                    SkeletonBlock.progress,
                    SkeletonBlock.logo,
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.card,
                  ],
                  [
                    const LearningStep(step: 3),
                    const LearningIllustration(
                      icon: Icons.track_changes_rounded,
                    ),
                    const LearningHeading(
                      'Chọn mục tiêu học tập',
                      centered: true,
                    ),
                    for (final (goal, caption, icon) in const [
                      (10, 'Nhẹ nhàng', Icons.eco_outlined),
                      (20, 'Đều đặn', Icons.event_available_outlined),
                      (30, 'Nghiêm túc', Icons.emoji_events_outlined),
                      (50, 'Chăm chỉ', Icons.workspace_premium_outlined),
                    ])
                      LearningChoice(
                        label: '$goal XP',
                        icon: icon,
                        subtitle: caption,
                        selected: state.xp == goal,
                        onTap: () => cubit.selectXp(goal),
                      ),
                    LearningCard(
                      child: Column(
                        children: [
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Nhắc nhở học tập'),
                            value: state.reminder,
                            onChanged: (enabled) {
                              cubit.setReminder(enabled);
                              AppToast.info(
                                enabled
                                    ? 'Đã bật nhắc nhở trong bản mẫu.'
                                    : 'Đã tắt nhắc nhở trong bản mẫu.',
                              );
                            },
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.schedule),
                            title: const Text('Thời gian nhắc'),
                            trailing: Text(
                              MaterialLocalizations.of(context).formatTimeOfDay(
                                TimeOfDay(
                                  hour: state.hour,
                                  minute: state.minute,
                                ),
                                alwaysUse24HourFormat: true,
                              ),
                            ),
                            enabled: state.reminder,
                            onTap: () async {
                              final time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay(
                                  hour: state.hour,
                                  minute: state.minute,
                                ),
                              );
                              if (time != null && context.mounted) {
                                cubit.setTime(time.hour, time.minute);
                                AppToast.success(
                                  'Đã chọn giờ nhắc trong bản mẫu.',
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                bottomNavigationBar: LearningFooter(
                  child: LearningPrimaryButton(
                    onPressed: () {
                      context.router.replaceAll([const LearningShellRoute()]);
                      AppToast.success(
                        'Đã chọn mục tiêu ${state.xp} XP mỗi ngày.',
                      );
                    },
                    label: 'Bắt đầu học',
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
