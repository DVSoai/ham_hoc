import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';

const _tones = [
  ('Thanh 1', 'mā', '妈', 'mẹ'),
  ('Thanh 2', 'má', '麻', 'cây gai dầu'),
  ('Thanh 3', 'mǎ', '马', 'ngựa'),
  ('Thanh 4', 'mà', '骂', 'mắng'),
];

const _initials = [
  'b',
  'p',
  'm',
  'f',
  'd',
  't',
  'n',
  'l',
  'g',
  'k',
  'h',
  'j',
  'q',
  'x',
  'zh',
  'ch',
  'sh',
  'r',
  'z',
  'c',
  's',
];

@RoutePage()
class PinyinPage extends StatelessWidget {
  const PinyinPage({super.key});

  @override
  Widget build(BuildContext context) => AppBackground(
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const BaseAppBar(title: 'Bảng Pinyin'),
        useSafeArea: true,
        body: LearningContent([
          const LearningHeading('4 thanh điệu'),
          for (final (tone, pinyin, character, meaning) in _tones)
            LearningCard(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('$tone • $pinyin $character'),
                subtitle: Text(meaning),
                trailing: PronunciationButton(text: character, locale: 'zh-CN'),
              ),
            ),
          const LearningHeading('Thanh mẫu'),
          LearningCard(
            child: Wrap(
              spacing: 14,
              runSpacing: 12,
              children: [
                for (final initial in _initials)
                  Text(initial, style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
          const LearningHeading('Bán nguyên âm'),
          const LearningCard(
            child: Text('y / w', style: TextStyle(fontSize: 20)),
          ),
          const LearningHeading('Vận mẫu đơn'),
          const LearningCard(
            child: Text(
              'a • o • e • i • u • ü',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ]),
      ),
    ),
  );
}
