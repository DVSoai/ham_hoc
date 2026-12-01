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
              entries: [
                PinyinInitial(symbol: 'b', sample: '八'),
                PinyinInitial(symbol: 'p', sample: '趴'),
                PinyinInitial(symbol: 'm', sample: '妈'),
                PinyinInitial(symbol: 'f', sample: '发'),
              ],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm đầu lưỡi',
              entries: [
                PinyinInitial(symbol: 'd', sample: '搭'),
                PinyinInitial(symbol: 't', sample: '他'),
                PinyinInitial(symbol: 'n', sample: '拿'),
                PinyinInitial(symbol: 'l', sample: '拉'),
              ],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm cuống lưỡi',
              entries: [
                PinyinInitial(symbol: 'g', sample: '哥'),
                PinyinInitial(symbol: 'k', sample: '科'),
                PinyinInitial(symbol: 'h', sample: '喝'),
              ],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm mặt lưỡi',
              entries: [
                PinyinInitial(symbol: 'j', sample: '鸡'),
                PinyinInitial(symbol: 'q', sample: '七'),
                PinyinInitial(symbol: 'x', sample: '西'),
              ],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm đầu lưỡi cong',
              entries: [
                PinyinInitial(symbol: 'zh', sample: '知'),
                PinyinInitial(symbol: 'ch', sample: '吃'),
                PinyinInitial(symbol: 'sh', sample: '诗'),
                PinyinInitial(symbol: 'r', sample: '日'),
              ],
            ),
            PinyinInitialGroup(
              label: 'Phụ âm răng',
              entries: [
                PinyinInitial(symbol: 'z', sample: '资'),
                PinyinInitial(symbol: 'c', sample: '疵'),
                PinyinInitial(symbol: 's', sample: '丝'),
              ],
            ),
          ],
          semivowels: [
            PinyinInitial(symbol: 'y', sample: '衣'),
            PinyinInitial(symbol: 'w', sample: '乌'),
          ],
          simpleFinals: 'a • o • e • i • u • ü',
        ),
      );
}
