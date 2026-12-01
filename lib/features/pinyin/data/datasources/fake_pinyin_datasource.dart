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
            PinyinGroup(
              label: 'Nhóm môi',
              entries: [
                PinyinSound(symbol: 'b', sample: '八'),
                PinyinSound(symbol: 'p', sample: '趴'),
                PinyinSound(symbol: 'm', sample: '妈'),
                PinyinSound(symbol: 'f', sample: '发'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm đầu lưỡi',
              entries: [
                PinyinSound(symbol: 'd', sample: '搭'),
                PinyinSound(symbol: 't', sample: '他'),
                PinyinSound(symbol: 'n', sample: '拿'),
                PinyinSound(symbol: 'l', sample: '拉'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm cuống lưỡi',
              entries: [
                PinyinSound(symbol: 'g', sample: '哥'),
                PinyinSound(symbol: 'k', sample: '科'),
                PinyinSound(symbol: 'h', sample: '喝'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm mặt lưỡi',
              entries: [
                PinyinSound(symbol: 'j', sample: '鸡'),
                PinyinSound(symbol: 'q', sample: '七'),
                PinyinSound(symbol: 'x', sample: '西'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm lưỡi cuộn',
              entries: [
                PinyinSound(symbol: 'zh', sample: '知'),
                PinyinSound(symbol: 'ch', sample: '吃'),
                PinyinSound(symbol: 'sh', sample: '诗'),
                PinyinSound(symbol: 'r', sample: '日'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm răng',
              entries: [
                PinyinSound(symbol: 'z', sample: '资'),
                PinyinSound(symbol: 'c', sample: '疵'),
                PinyinSound(symbol: 's', sample: '丝'),
              ],
            ),
          ],
          semivowels: [
            PinyinSound(symbol: 'y', sample: '衣'),
            PinyinSound(symbol: 'w', sample: '乌'),
          ],
          finalGroups: [
            PinyinGroup(
              label: 'Nguyên âm đơn',
              entries: [
                PinyinSound(symbol: 'a', sample: '啊'),
                PinyinSound(symbol: 'o', sample: '哦'),
                PinyinSound(symbol: 'e', sample: '鹅'),
                PinyinSound(symbol: 'i', sample: '衣'),
                PinyinSound(symbol: 'u', sample: '乌'),
                PinyinSound(symbol: 'ü', sample: '迂'),
              ],
            ),
            PinyinGroup(
              label: 'Vận mẫu kép',
              entries: [
                PinyinSound(symbol: 'ai', sample: '哀'),
                PinyinSound(symbol: 'ei', sample: '欸'),
                PinyinSound(symbol: 'ao', sample: '凹'),
                PinyinSound(symbol: 'ou', sample: '欧'),
              ],
            ),
            PinyinGroup(
              label: 'Vận mẫu mũi',
              entries: [
                PinyinSound(symbol: 'an', sample: '安'),
                PinyinSound(symbol: 'en', sample: '恩'),
                PinyinSound(symbol: 'ang', sample: '昂'),
                PinyinSound(symbol: 'eng', sample: '风'),
                PinyinSound(symbol: 'ong', sample: '东'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm i-',
              entries: [
                PinyinSound(symbol: 'ia', sample: '呀'),
                PinyinSound(symbol: 'ie', sample: '耶'),
                PinyinSound(symbol: 'iao', sample: '腰'),
                PinyinSound(symbol: 'iu', sample: '优'),
                PinyinSound(symbol: 'ian', sample: '烟'),
                PinyinSound(symbol: 'in', sample: '因'),
                PinyinSound(symbol: 'iang', sample: '央'),
                PinyinSound(symbol: 'ing', sample: '英'),
                PinyinSound(symbol: 'iong', sample: '雍'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm u-',
              entries: [
                PinyinSound(symbol: 'ua', sample: '蛙'),
                PinyinSound(symbol: 'uo', sample: '窝'),
                PinyinSound(symbol: 'uai', sample: '歪'),
                PinyinSound(symbol: 'ui', sample: '威'),
                PinyinSound(symbol: 'uan', sample: '弯'),
                PinyinSound(symbol: 'un', sample: '温'),
                PinyinSound(symbol: 'uang', sample: '汪'),
                PinyinSound(symbol: 'ueng', sample: '翁'),
              ],
            ),
            PinyinGroup(
              label: 'Nhóm ü-',
              entries: [
                PinyinSound(symbol: 'üe', sample: '约'),
                PinyinSound(symbol: 'üan', sample: '冤'),
                PinyinSound(symbol: 'ün', sample: '晕'),
              ],
            ),
          ],
        ),
      );
}
