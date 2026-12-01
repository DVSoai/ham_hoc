import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum DailyGoalOption {
  gentle(xp: 10, caption: 'Nhẹ nhàng', icon: LucideIcons.sprout),
  steady(xp: 20, caption: 'Đều đặn', icon: LucideIcons.calendarCheck),
  serious(xp: 30, caption: 'Nghiêm túc', icon: LucideIcons.trophy),
  diligent(xp: 50, caption: 'Chăm chỉ', icon: LucideIcons.award);

  const DailyGoalOption({
    required this.xp,
    required this.caption,
    required this.icon,
  });

  final int xp;
  final String caption;
  final IconData icon;
}
