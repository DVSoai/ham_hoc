import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/daily_goal_cubit.dart';

@RoutePage()
class DailyGoalPage extends StatelessWidget {
  const DailyGoalPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => DailyGoalCubit(),
    child: BlocBuilder<DailyGoalCubit, DailyGoalState>(
      builder: (context, state) {
        final cubit = context.read<DailyGoalCubit>();
        return AppBackground(
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const BaseAppBar(title: 'Bước 3/3'),
              useSafeArea: true,
              body: LearningContent([
                const LearningProgress(value: 1, label: 'Bước 3/3'),
                const LearningHeading('Mục tiêu mỗi ngày'),
                for (final goal in [10, 20, 30, 50])
                  LearningChoice(
                    label: '$goal XP',
                    icon: Icons.bolt_rounded,
                    selected: state.xp == goal,
                    onTap: () => cubit.selectXp(goal),
                  ),
                LearningCard(
                  child: Column(
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Nhắc nhở'),
                        value: state.reminder,
                        onChanged: cubit.setReminder,
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.schedule),
                        title: Text(
                          MaterialLocalizations.of(context).formatTimeOfDay(
                            TimeOfDay(hour: state.hour, minute: state.minute),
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
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ]),
              bottomNavigationBar: LearningFooter(
                child: FilledButton(
                  onPressed: () =>
                      context.router.replaceAll([const HomeRoute()]),
                  child: const Text('Bắt đầu học'),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
