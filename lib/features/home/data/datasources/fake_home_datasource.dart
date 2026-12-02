import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../lesson_engine/domain/lesson.dart';
import '../../domain/entities/home_content.dart';

class FakeHomeDatasource implements LearningPreviewSource<HomeContent> {
  const FakeHomeDatasource(this._lessons, this._preferences);

  final LessonRepository _lessons;
  final LearningPreferencesRepository _preferences;

  @override
  Future<HomeContent> fetch() async {
    final active = (await _preferences.read()).courseSelection.activeCourse;
    final level = active.enrollment.startingLevel;
    final unit = await _lessons.unit(
      LessonAddress(active.course, level: level.name),
    );
    final lessons = unit?.lessons ?? [];
    final firstAvailable = lessons.indexWhere((entry) => entry.available);
    return HomeContent(
      greeting: 'Chào mừng, Bạn học!',
      unit: 1,
      unitName: unit?.title ?? 'Đang cập nhật',
      gems: 0,
      todayXp: 10,
      level: '${level.label} — Nền tảng',
      currentLesson: firstAvailable + 1,
      reviewDue: 12,
      topics: const ['Ẩm thực', 'Du lịch', 'Mua sắm'],
      reviewDestination: LearningPathDestination.review,
      shortcuts: const [
        HomeShortcut('Lộ trình học', LearningPathDestination.learningPath),
        HomeShortcut('Luyện tập', LearningPathDestination.practice),
        HomeShortcut('Hội thoại', LearningPathDestination.story),
      ],
      lessons: [
        for (final (index, lesson) in lessons.indexed)
          LearningPathEntry(
            title: lesson.title,
            status: !lesson.available
                ? LessonStatus.planned
                : index == firstAvailable
                ? LessonStatus.current
                : LessonStatus.available,
            assetLesson: lesson.order,
          ),
      ],
    );
  }
}
