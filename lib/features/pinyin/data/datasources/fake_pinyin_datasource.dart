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
          initials: [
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
          ],
          semivowels: 'y / w',
          simpleFinals: 'a • o • e • i • u • ü',
        ),
      );
}
