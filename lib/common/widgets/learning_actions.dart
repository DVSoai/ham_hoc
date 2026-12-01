import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';

class LearningPrimaryButton extends StatelessWidget {
  const LearningPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.showArrow = true,
    this.success = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool showArrow;
  final bool success;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: success
          ? FilledButton.styleFrom(
              backgroundColor: AppColors.success.withAlpha(34),
              foregroundColor: AppColors.success,
            )
          : null,
      onPressed: onPressed,
      icon: icon != null
          ? Icon(icon)
          : showArrow && !success
          ? const Icon(LucideIcons.arrowRight)
          : null,
      iconAlignment: icon != null ? IconAlignment.start : IconAlignment.end,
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
        ? OutlinedButton.styleFrom(
            foregroundColor: AppColors.error,
            backgroundColor: AppColors.error.withAlpha(25),
            side: BorderSide.none,
            minimumSize: const Size(48, 52),
          )
        : OutlinedButton.styleFrom(
            foregroundColor: AppColors.indigoDark,
            side: const BorderSide(color: AppColors.indigo),
            minimumSize: const Size(48, 52),
          ),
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
    this.leading,
    this.minHeight = 58,
  });

  final String label;
  final IconData icon;
  final String? subtitle;
  final Widget? leading;
  final double minHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    minTileHeight: minHeight,
    leading: leading ?? Icon(icon, color: AppColors.indigo),
    title: Text(label, style: Theme.of(context).textTheme.titleMedium),
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: const Icon(LucideIcons.chevronRight),
    onTap: onTap,
  );
}
