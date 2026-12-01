import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../bloc/flashcard_cubit.dart';

@RoutePage()
class FlashcardPage extends StatelessWidget {
  const FlashcardPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => FlashcardCubit(),
    child: BlocBuilder<FlashcardCubit, FlashcardState>(
      builder: (context, state) {
        final cubit = context.read<FlashcardCubit>();
        return AppBackground(
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const BaseAppBar(title: 'Flashcard ôn tập'),
              useSafeArea: true,
              body: LearningContent([
                const LearningHeading('12 từ cần ôn hôm nay'),
                const Text('3/12'),
                const LearningProgress(value: 3 / 12, label: 'Đã ôn 3/12'),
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
                  child: Text(state.flipped ? 'Xem mặt trước' : 'Lật thẻ'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => cubit.rate(FlashcardFeedback.again),
                        child: const Text('Chưa nhớ'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () =>
                            cubit.rate(FlashcardFeedback.remembered),
                        child: const Text('Đã nhớ'),
                      ),
                    ),
                  ],
                ),
                if (state.feedback != FlashcardFeedback.pending)
                  Text(
                    state.feedback == FlashcardFeedback.remembered
                        ? 'Đã đánh dấu nhớ'
                        : 'Đã đánh dấu ôn lại',
                  ),
              ]),
            ),
          ),
        );
      },
    ),
  );
}
