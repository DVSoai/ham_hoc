import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/ipa_content.dart';

class FakeIpaDatasource extends SampleLearningPreviewSource<IpaContent> {
  const FakeIpaDatasource()
    : super(
        const IpaContent([
          IpaGroup('Nguyên âm đơn', [
            IpaSound('/iː/', 'see'),
            IpaSound('/ɪ/', 'sit'),
            IpaSound('/e/', 'bed'),
            IpaSound('/æ/', 'cat'),
            IpaSound('/ʌ/', 'cup'),
            IpaSound('/ɑː/', 'car'),
            IpaSound('/ɒ/', 'hot'),
            IpaSound('/ɔː/', 'door'),
            IpaSound('/ʊ/', 'book'),
            IpaSound('/uː/', 'food'),
            IpaSound('/ə/', 'about'),
            IpaSound('/ɜː/', 'bird'),
          ]),
          IpaGroup('Nguyên âm đôi', [
            IpaSound('/eɪ/', 'day'),
            IpaSound('/aɪ/', 'my'),
            IpaSound('/ɔɪ/', 'boy'),
            IpaSound('/əʊ/', 'go'),
            IpaSound('/aʊ/', 'now'),
            IpaSound('/ɪə/', 'here'),
            IpaSound('/eə/', 'hair'),
            IpaSound('/ʊə/', 'pure'),
          ]),
          IpaGroup('Phụ âm', [
            IpaSound('/p/', 'pen'),
            IpaSound('/b/', 'book'),
            IpaSound('/t/', 'tea'),
            IpaSound('/d/', 'dog'),
            IpaSound('/k/', 'cat'),
            IpaSound('/g/', 'go'),
            IpaSound('/f/', 'fish'),
            IpaSound('/v/', 'van'),
            IpaSound('/θ/', 'think'),
            IpaSound('/ð/', 'this'),
            IpaSound('/s/', 'see'),
            IpaSound('/z/', 'zoo'),
            IpaSound('/ʃ/', 'she'),
            IpaSound('/ʒ/', 'television'),
            IpaSound('/h/', 'hat'),
            IpaSound('/tʃ/', 'chair'),
            IpaSound('/dʒ/', 'job'),
            IpaSound('/m/', 'man'),
            IpaSound('/n/', 'nose'),
            IpaSound('/ŋ/', 'sing'),
            IpaSound('/l/', 'leg'),
            IpaSound('/r/', 'red'),
            IpaSound('/w/', 'wet'),
            IpaSound('/j/', 'yes'),
          ]),
        ]),
      );
}
