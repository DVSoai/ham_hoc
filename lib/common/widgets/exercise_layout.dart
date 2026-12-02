import 'package:flutter/material.dart';

import 'learning_actions.dart';
import 'learning_widgets.dart';

class ExerciseLayout extends StatelessWidget {
  const ExerciseLayout({
    super.key,
    required this.title,
    required this.children,
    required this.onCheck,
    this.checkLabel = 'Kiểm tra',
    this.secondaryAction,
    this.showCheckArrow = false,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onCheck;
  final String checkLabel;
  final LearningSecondaryButton? secondaryAction;
  final bool showCheckArrow;

  @override
  Widget build(BuildContext context) {
    final primary = LearningPrimaryButton(
      label: checkLabel,
      showArrow: showCheckArrow,
      onPressed: onCheck,
    );
    final secondary = secondaryAction;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: LearningChip(title),
              ),
              for (final child in children)
                Padding(padding: const EdgeInsets.only(top: 12), child: child),
            ],
          ),
        ),
        SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: secondary == null
              ? SizedBox(width: double.infinity, child: primary)
              : LearningButtonRow(secondary: secondary, primary: primary),
        ),
      ],
    );
  }
}
