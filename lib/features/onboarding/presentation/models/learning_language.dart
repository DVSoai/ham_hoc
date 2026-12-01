import 'package:flutter/material.dart';

import '../../../../shared/domain/entities/course_language.dart';

import '../../../../core/theme/app_colors.dart';

enum LearningLanguage {
  english(
    label: 'Tiếng Anh',
    color: AppColors.english,
    code: 'EN',
    flag: 'gb',
    englishLabel: 'English',
  ),
  korean(
    label: 'Tiếng Hàn',
    color: AppColors.korean,
    code: 'KO',
    flag: 'kr',
    englishLabel: 'Korean',
  ),
  chinese(
    label: 'Tiếng Trung',
    color: AppColors.chinese,
    code: 'ZH',
    flag: 'cn',
    englishLabel: 'Chinese',
  );

  const LearningLanguage({
    required this.label,
    required this.color,
    required this.code,
    required this.flag,
    required this.englishLabel,
  });

  final String label;
  final Color color;
  final String code;
  final String flag;
  final String englishLabel;

  bool get isAvailable => CourseLanguage.values.byName(name).isAvailable;
}
