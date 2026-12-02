import 'package:flutter/material.dart';

import 'learning_actions.dart';
import 'learning_widgets.dart';

class ExerciseLayout extends StatelessWidget {
  const ExerciseLayout({
    super.key,
    required this.title,
    required this.children,
    required this.onCheck,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onCheck;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(alignment: Alignment.centerLeft, child: LearningChip(title)),
            for (final child in children)
              Padding(padding: const EdgeInsets.only(top: 12), child: child),
          ],
        ),
      ),
      SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: SizedBox(
          width: double.infinity,
          child: LearningPrimaryButton(
            label: 'Kiểm tra',
            showArrow: false,
            onPressed: onCheck,
          ),
        ),
      ),
    ],
  );
}
