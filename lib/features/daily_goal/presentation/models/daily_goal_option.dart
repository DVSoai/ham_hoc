import 'package:flutter/material.dart';

enum DailyGoalOption {
  gentle(xp: 10, caption: 'Nhẹ nhàng', icon: Icons.eco_outlined),
  steady(xp: 20, caption: 'Đều đặn', icon: Icons.event_available_outlined),
  serious(xp: 30, caption: 'Nghiêm túc', icon: Icons.emoji_events_outlined),
  diligent(xp: 50, caption: 'Chăm chỉ', icon: Icons.workspace_premium_outlined);

  const DailyGoalOption({
    required this.xp,
    required this.caption,
    required this.icon,
  });

  final int xp;
  final String caption;
  final IconData icon;
}
