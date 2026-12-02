import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/learning_level.dart';

final class PlacementAssessment {
  const PlacementAssessment({
    required this.course,
    required this.groups,
    required this.highestAvailable,
  });

  final Course course;
  final List<PlacementGroup> groups;
  final LearningLevel highestAvailable;

  List<PlacementQuestion> get questions => [
    for (final group in groups) ...group.questions,
  ];

  PlacementOutcome score(List<int> answers) {
    if (answers.length != questions.length) {
      throw ArgumentError('Placement must have one answer for every question.');
    }
    var offset = 0;
    var allLowerPassed = true;
    var recommended = LearningLevel.l0;
    final results = <PlacementGroupScore>[];
    for (final group in groups) {
      var correct = 0;
      for (final question in group.questions) {
        if (answers[offset++] == question.correctIndex) correct++;
      }
      final result = PlacementGroupScore(
        group.level,
        correct,
        group.questions.length,
      );
      results.add(result);
      allLowerPassed = allLowerPassed && result.passed;
      if (allLowerPassed && group.level.index <= highestAvailable.index) {
        recommended = group.level;
      }
    }
    return PlacementOutcome(course, recommended, List.unmodifiable(results));
  }
}

final class PlacementGroup {
  const PlacementGroup(this.level, this.questions);
  final LearningLevel level;
  final List<PlacementQuestion> questions;
}

final class PlacementQuestion {
  const PlacementQuestion(this.prompt, this.choices, this.correctIndex);
  final String prompt;
  final List<String> choices;
  final int correctIndex;
}

final class PlacementGroupScore {
  const PlacementGroupScore(this.level, this.correct, this.total);
  final LearningLevel level;
  final int correct;
  final int total;

  bool get passed => correct * 3 >= total * 2;
  int get percentage => (100 * correct / total).round();
}

final class PlacementOutcome {
  const PlacementOutcome(this.course, this.recommended, this.groups);
  final Course course;
  final LearningLevel recommended;
  final List<PlacementGroupScore> groups;
}
