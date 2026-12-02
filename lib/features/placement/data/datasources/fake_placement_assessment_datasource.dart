import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../../../shared/domain/entities/learning_level.dart';
import '../../domain/entities/placement_assessment.dart';

// Korean preview questions, to be replaced by the B7 content pack.
class FakePlacementAssessmentDatasource
    extends SampleLearningPreviewSource<PlacementAssessment> {
  const FakePlacementAssessmentDatasource()
    : super(
        const PlacementAssessment(
          course: Course.korean,
          highestAvailable: LearningLevel.l1,
          groups: [
            PlacementGroup(LearningLevel.l0, [
              PlacementQuestion('Chọn cách đọc của 가.', ['ga', 'na', 'ma'], 0),
              PlacementQuestion('Chọn cách đọc của 나.', ['da', 'na', 'ra'], 1),
              PlacementQuestion('Chọn cách đọc của 아.', ['o', 'u', 'a'], 2),
            ]),
            PlacementGroup(LearningLevel.l1, [
              PlacementQuestion('사과 có nghĩa là gì?', [
                'Quả cam',
                'Quả táo',
                'Cơm',
              ], 1),
              PlacementQuestion('밥 có nghĩa là gì?', [
                'Cơm',
                'Sách',
                'Quả táo',
              ], 0),
              PlacementQuestion('좋아해요 có nghĩa là gì?', [
                'Ăn',
                'Đọc',
                'Thích',
              ], 2),
            ]),
            PlacementGroup(LearningLevel.l2, [
              PlacementQuestion('저는 밥을 먹어요. có nghĩa là gì?', [
                'Tôi thích táo.',
                'Tôi ăn cơm.',
                'Tôi đọc sách.',
              ], 1),
              PlacementQuestion('Đâu là tân ngữ trong 저는 사과를 좋아해요.?', [
                '저는',
                '좋아해요',
                '사과를',
              ], 2),
            ]),
            PlacementGroup(LearningLevel.l3, [
              PlacementQuestion(
                'Khi được hỏi 무엇을 좋아해요? (Bạn thích gì?), câu nào trả lời rằng bạn thích táo?',
                ['저는 사과를 좋아해요.', '저는 밥을 먹어요.', '사과가 없어요.'],
                0,
              ),
              PlacementQuestion(
                '저는 사과를 좋아하지만 지금은 밥을 먹어요. Mệnh đề nào cho biết việc đang làm?',
                ['저는 사과를 좋아하지만', '사과를', '지금은 밥을 먹어요'],
                2,
              ),
            ]),
          ],
        ),
      );
}
