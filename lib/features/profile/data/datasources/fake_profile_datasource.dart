import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/profile_content.dart';

class FakeProfileDatasource
    extends SampleLearningPreviewSource<ProfileContent> {
  const FakeProfileDatasource()
    : super(
        const ProfileContent(
          name: 'Bạn học',
          xp: 120,
          streakDays: 3,
          words: 12,
          streakBadge: 'Chăm chỉ 3 ngày',
          unitBadge: 'Hoàn thành Unit 1',
          goalXp: 20,
          reminderTime: '20:00',
          language: 'Tiếng Hàn',
        ),
      );
}
