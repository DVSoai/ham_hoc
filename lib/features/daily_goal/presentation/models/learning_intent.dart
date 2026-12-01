import 'package:flutter/material.dart';

enum LearningIntent {
  communication(
    'Giao tiếp cơ bản',
    'Tự tin trong các tình huống hằng ngày',
    Icons.track_changes,
  ),
  study('Học tập', 'Phục vụ việc học, thi cử', Icons.school),
  work('Công việc', 'Sử dụng trong môi trường làm việc', Icons.work_rounded),
  travel('Du lịch', 'Giao tiếp khi đi du lịch, khám phá', Icons.flight_rounded);

  const LearningIntent(this.label, this.caption, this.icon);

  final String label;
  final String caption;
  final IconData icon;
}
