import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/vocabulary_cubit.dart';

@RoutePage()
class VocabularyPage extends StatelessWidget {
  const VocabularyPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => VocabularyCubit(),
    child: BlocBuilder<VocabularyCubit, bool>(
      builder: (context, state) {
        final cubit = context.read<VocabularyCubit>();
        return AppBackground(
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const BaseAppBar(title: 'Học từ mới'),
              useSafeArea: true,
              body: LearningContent([
                const Text('Từ mới 1/5'),
                const LearningProgress(value: 1 / 5, label: 'Từ mới 1/5'),
                LearningCard(
                  highlight: true,
                  child: Column(
                    children: [
                      Text(
                        '사과',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const Text('[sa-gwa]'),
                      const PronunciationButton(text: '사과'),
                      const LearningHeading('Quả táo'),
                    ],
                  ),
                ),
                const LearningCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ví dụ'),
                      SizedBox(height: 8),
                      Text('저는 사과를 좋아해요.'),
                      Text('Tôi thích ăn táo.'),
                    ],
                  ),
                ),
              ]),
              bottomNavigationBar: LearningFooter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton(
                      onPressed: state ? null : cubit.remember,
                      child: Text(state ? 'Đã đánh dấu nhớ' : 'Đã nhớ'),
                    ),
                    FilledButton(
                      onPressed: () =>
                          context.router.push(const GrammarRoute()),
                      child: const Text('Tiếp theo'),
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
}
