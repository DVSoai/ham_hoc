import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum LearningIntent {
  communication(
    'Giao tiếp cơ bản',
    'Tự tin trong các tình huống hằng ngày',
    LucideIcons.target,
  ),
  study('Học tập', 'Phục vụ việc học, thi cử', LucideIcons.graduationCap),
  work('Công việc', 'Sử dụng trong môi trường làm việc', LucideIcons.briefcase),
  travel('Du lịch', 'Giao tiếp khi đi du lịch, khám phá', LucideIcons.plane);

  const LearningIntent(this.label, this.caption, this.icon);

  final String label;
  final String caption;
  final IconData icon;
}
