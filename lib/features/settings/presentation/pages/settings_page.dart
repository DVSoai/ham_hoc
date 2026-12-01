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
import '../../domain/entities/settings_content.dart';
import '../bloc/settings_cubit.dart';
import '../bloc/settings_state.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SettingsCubit(),
    child: BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();
        return LearningPreview<SettingsContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(title: 'Cài đặt'),
                useSafeArea: true,
                body: LearningContent<SettingsContent>.preview(
                  const [
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                  ],
                  (data) => [
                    for (final item in data.items)
                      LearningCard(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: switch (item.id) {
                          SettingsItemId.notifications => SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            secondary: Icon(_icon(item.id)),
                            title: Text(item.label),
                            subtitle: Text(item.subtitle),
                            value: state.notifications,
                            onChanged: cubit.setNotifications,
                          ),
                          SettingsItemId.sound => SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            secondary: Icon(_icon(item.id)),
                            title: Text(item.label),
                            subtitle: Text(item.subtitle),
                            value: state.sound,
                            onChanged: cubit.setSound,
                          ),
                          _ => LearningActionTile(
                            icon: _icon(item.id),
                            label: item.label,
                            subtitle: item.subtitle,
                            onTap: () => AppToast.info(item.subtitle),
                          ),
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );

  IconData _icon(SettingsItemId item) => switch (item) {
    SettingsItemId.account => Icons.account_circle_outlined,
    SettingsItemId.notifications => Icons.notifications_none_rounded,
    SettingsItemId.sound => Icons.volume_up_outlined,
    SettingsItemId.offline => Icons.download_rounded,
    SettingsItemId.language => Icons.language_rounded,
    SettingsItemId.support => Icons.help_outline_rounded,
    SettingsItemId.about => Icons.info_outline_rounded,
  };
}
