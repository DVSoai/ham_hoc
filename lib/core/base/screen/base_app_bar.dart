import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// AppBar chung của app.
class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  /// Thay thế [title] bằng widget tuỳ chỉnh.
  final Widget? customTitle;
  final TextStyle? titleTextStyle;
  final List<Widget>? actions;

  /// Thay nút back mặc định.
  final Widget? leading;

  /// false → ẩn nút back.
  final bool showLeading;

  /// Mặc định: `Navigator.maybePop`.
  final VoidCallback? onBack;

  /// Mặc định trong suốt để thấy [AppBackground].
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool centerTitle;
  final PreferredSizeWidget? bottom;

  /// Kẻ một đường mảnh dưới AppBar (bị bỏ qua nếu có [bottom]).
  final bool showBottomDivider;

  const BaseAppBar({
    super.key,
    this.title,
    this.customTitle,
    this.titleTextStyle,
    this.actions,
    this.leading,
    this.showLeading = true,
    this.onBack,
    this.backgroundColor = Colors.transparent,
    this.foregroundColor,
    this.centerTitle = true,
    this.bottom,
    this.showBottomDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canGoBack = onBack != null || Navigator.of(context).canPop();

    return AppBar(
      title:
          customTitle ??
          (title == null
              ? null
              : Text(
                  title!,
                  style:
                      titleTextStyle ??
                      theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: foregroundColor,
                      ),
                )),
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: showLeading && (leading != null || canGoBack)
          ? leading ??
                IconButton(
                  icon: const Icon(LucideIcons.chevronLeft, size: 20),
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                )
          : null,
      actions: actions,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      bottom: bottom ?? (showBottomDivider ? _divider(theme) : null),
    );
  }

  PreferredSizeWidget _divider(ThemeData theme) => PreferredSize(
    preferredSize: const Size.fromHeight(1),
    child: Divider(
      height: 1,
      thickness: 1,
      color: theme.colorScheme.outlineVariant,
    ),
  );

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight +
        (bottom?.preferredSize.height ?? (showBottomDivider ? 1 : 0)),
  );
}
