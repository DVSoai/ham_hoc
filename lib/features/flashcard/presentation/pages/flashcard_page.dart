import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/di/injector.dart';
import '../bloc/flashcard_cubit.dart';

@RoutePage()
class FlashcardPage extends StatelessWidget {
  const FlashcardPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<FlashcardCubit>(),
    child: BlocBuilder<FlashcardCubit, FlashcardState>(
      builder: (context, state) {
        final cubit = context.read<FlashcardCubit>();
        return AppBackground(
          gradient: AppTheme.learningBackground,
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const BaseAppBar(title: 'Ôn tập từ vựng'),
              useSafeArea: true,
              body: LearningContent([
                const LearningHeading('12 từ cần ôn hôm nay'),
                Semantics(
                  button: true,
                  hint: 'Lật thẻ',
                  child: GestureDetector(
                    onTap: cubit.flip,
                    child: LearningCard(
                      highlight: true,
                      child: SizedBox(
                        height: 220,
                        child: Center(
                          child: Text(
                            state.flipped ? 'Quả táo' : '사과',
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: cubit.flip,
                  child: Text(
                    state.flipped
                        ? 'Xem mặt trước'
                        : 'Chạm để lật thẻ xem nghĩa',
                  ),
                ),
                const Text('Tiến độ ôn tập • 3/12'),
                const LearningProgress(value: 3 / 12, label: 'Đã ôn 3/12'),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                        ),
                        onPressed: () {
                          cubit.rate(FlashcardFeedback.again);
                          AppToast.info('Đã đánh dấu ôn lại.');
                        },
                        child: const Text('Chưa nhớ'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.success,
                        ),
                        onPressed: () {
                          cubit.rate(FlashcardFeedback.remembered);
                          AppToast.success('Đã đánh dấu nhớ.');
                        },
                        child: const Text('Đã nhớ'),
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ),
        );
      },
    ),
  );
}
