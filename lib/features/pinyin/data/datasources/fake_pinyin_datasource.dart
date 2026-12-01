import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/pinyin_content.dart';

class FakePinyinDatasource extends SampleLearningPreviewSource<PinyinContent> {
  const FakePinyinDatasource()
    : super(
        const PinyinContent(
          toneNote: 'Thanh điệu đổi nghĩa của từ.',
          tones: [
            PinyinTone(
              label: 'Thanh 1',
              pinyin: 'mā',
              character: '妈',
              meaning: 'mẹ',
            ),
            PinyinTone(
              label: 'Thanh 2',
              pinyin: 'má',
              character: '麻',
              meaning: 'cây gai dầu',
            ),
            PinyinTone(
              label: 'Thanh 3',
              pinyin: 'mǎ',
              character: '马',
              meaning: 'ngựa',
            ),
            PinyinTone(
              label: 'Thanh 4',
              pinyin: 'mà',
              character: '骂',
              meaning: 'mắng',
            ),
          ],
          initialGroups: [
            PinyinInitialGroup(
              label: 'Phụ âm hàng môi',
              entries: ['b', 'p', 'm', 'f'],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm đầu lưỡi',
              entries: ['d', 't', 'n', 'l'],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm cuống lưỡi',
              entries: ['g', 'k', 'h'],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm mặt lưỡi',
              entries: ['j', 'q', 'x'],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm đầu lưỡi cong',
              entries: ['zh', 'ch', 'sh', 'r'],
            ),
            PinyinInitialGroup(label: 'Phụ âm răng', entries: ['z', 'c', 's']),
          ],
          semivowels: 'y / w',
          simpleFinals: 'a • o • e • i • u • ü',
        ),
      );
}
