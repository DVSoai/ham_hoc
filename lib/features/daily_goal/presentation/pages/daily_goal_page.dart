import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/di/injector.dart';
import '../../../../shared/data/datasources/local_learning_preferences.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/daily_goal_cubit.dart';
import '../bloc/daily_goal_state.dart';
import '../models/daily_goal_option.dart';
import '../models/learning_intent.dart';
import '../../domain/entities/daily_goal_content.dart';

@RoutePage()
class DailyGoalPage extends StatelessWidget {
  const DailyGoalPage({super.key, this.showXpSettings = false});

  final bool showXpSettings;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => DailyGoalCubit(sl<LocalLearningPreferences>()),
    child: BlocBuilder<DailyGoalCubit, DailyGoalState>(
      builder: (context, state) {
        final cubit = context.read<DailyGoalCubit>();
        return LearningPreview<DailyGoalContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent<DailyGoalContent>.preview(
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
                  (data) => [
                    LearningStep(step: data.step, totalSteps: data.totalSteps),
                    if (!showXpSettings) ...[
                      const LearningHeading(
                        'Mục tiêu học tập của bạn là gì?',
                        centered: true,
                      ),
                      const Text(
                        'Chọn mục tiêu để cá nhân hóa lộ trình học.',
                        textAlign: TextAlign.center,
                      ),
                      for (final intent in LearningIntent.values)
                        LearningChoice(
                          label: intent.label,
                          subtitle: intent.caption,
                          icon: intent.icon,
                          selected: state.intent == intent,
                          onTap: () => cubit.selectIntent(intent),
                        ),
                    ],
                    if (showXpSettings) ...[
                      const LearningArt('goal', height: 119),
                      const LearningHeading(
                        'Chọn mục tiêu học tập',
                        centered: true,
                      ),
                      for (final option in DailyGoalOption.values)
                        LearningChoice(
                          label: '${option.xp} XP',
                          icon: option.icon,
                          leading: LearningArt(
                            _xpArt(option),
                            width: 45,
                            height: 43,
                          ),
                          subtitle: option.caption,
                          selected: state.xp == option.xp,
                          onTap: () => cubit.selectXp(option.xp),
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
                              leading: const Icon(LucideIcons.clock),
                              title: const Text('Thời gian nhắc'),
                              trailing: Text(
                                MaterialLocalizations.of(
                                  context,
                                ).formatTimeOfDay(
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
                  ],
                ),
                bottomNavigationBar: LearningFooter<DailyGoalContent>(
                  child: LearningPrimaryButton(
                    onPressed: () async {
                      try {
                        await cubit.save(xpSettings: showXpSettings);
                      } catch (_) {
                        AppToast.error(
                          'Không lưu được mục tiêu. Vui lòng thử lại.',
                        );
                        return;
                      }
                      if (!context.mounted) return;
                      if (showXpSettings) {
                        context.router.maybePop();
                      } else {
                        context.router.replaceAll([const LearningShellRoute()]);
                      }
                      AppToast.success(
                        showXpSettings
                            ? 'Đã chọn mục tiêu ${state.xp} XP mỗi ngày.'
                            : 'Đã chọn mục tiêu: ${state.intent.label}.',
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

String _xpArt(DailyGoalOption option) => switch (option) {
  DailyGoalOption.gentle => 'sprout',
  DailyGoalOption.steady => 'calendar',
  DailyGoalOption.serious => 'trophy_small',
  DailyGoalOption.diligent => 'crown',
};
