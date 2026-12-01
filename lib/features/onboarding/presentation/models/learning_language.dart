import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

enum LearningLanguage {
  english(label: 'Tiếng Anh', color: AppColors.english, code: 'EN'),
  korean(label: 'Tiếng Hàn', color: AppColors.korean, code: 'KO'),
  chinese(label: 'Tiếng Trung', color: AppColors.chinese, code: 'ZH');

  const LearningLanguage({
    required this.label,
    required this.color,
    required this.code,
  });

  final String label;
  final Color color;
  final String code;
}
