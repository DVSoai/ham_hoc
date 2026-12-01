import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class LearningPrimaryButton extends StatelessWidget {
  const LearningPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.success = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final style = success
        ? FilledButton.styleFrom(backgroundColor: AppColors.success)
        : null;
    return FilledButton.icon(
      style: style,
      onPressed: onPressed,
      icon: icon == null ? null : Icon(icon),
      label: Text(label, textAlign: TextAlign.center),
    );
  }
}

class LearningSecondaryButton extends StatelessWidget {
  const LearningSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.warning = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool warning;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onPressed,
    style: warning
        ? OutlinedButton.styleFrom(foregroundColor: AppColors.error)
        : null,
    child: Text(label, textAlign: TextAlign.center),
  );
}

class LearningButtonRow extends StatelessWidget {
  const LearningButtonRow({
    super.key,
    required this.secondary,
    required this.primary,
  });

  final LearningSecondaryButton secondary;
  final LearningPrimaryButton primary;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 260 ||
          MediaQuery.textScalerOf(context).scale(14) > 21) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [secondary, const SizedBox(height: 8), primary],
        );
      }
      return Row(
        children: [
          Expanded(child: secondary),
          const SizedBox(width: 12),
          Expanded(child: primary),
        ],
      );
    },
  );
}

class LearningActionTile extends StatelessWidget {
  const LearningActionTile({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.subtitle,
  });

  final String label;
  final IconData icon;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: AppColors.indigo),
    title: Text(label),
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}
