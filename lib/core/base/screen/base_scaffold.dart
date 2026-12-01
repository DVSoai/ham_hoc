import 'package:flutter/material.dart';

/// Cấu hình cho [BaseScaffold].
class BaseScaffoldConfigs {
  static const double horizontalPadding = 16;

  final GlobalKey<ScaffoldState>? key;
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final Widget? drawer;
  final Widget? endDrawer;

  /// Mặc định trong suốt để thấy [AppBackground].
  final Color backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool extendBody;
  final bool extendBodyBehindAppBar;

  /// Thêm padding ngang [horizontalPadding] cho [body].
  final bool isPaddingHorizontal;

  /// Bọc [body] trong SafeArea (bỏ cạnh trên vì đã có AppBar).
  final bool useSafeArea;

  const BaseScaffoldConfigs({
    this.key,
    this.appBar,
    this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.drawer,
    this.endDrawer,
    this.backgroundColor = Colors.transparent,
    this.resizeToAvoidBottomInset,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
    this.isPaddingHorizontal = false,
    this.useSafeArea = false,
  });
}

/// Scaffold chung, nhận cấu hình qua [BaseScaffoldConfigs].
class BaseScaffold extends StatelessWidget {
  final BaseScaffoldConfigs configs;

  const BaseScaffold({super.key, required this.configs});

  @override
  Widget build(BuildContext context) {
    Widget? body = configs.body;
    if (body != null && configs.isPaddingHorizontal) {
      body = Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: BaseScaffoldConfigs.horizontalPadding,
        ),
        child: body,
      );
    }
    if (body != null && configs.useSafeArea) {
      body = SafeArea(top: configs.appBar == null, child: body);
    }

    return Scaffold(
      key: configs.key,
      appBar: configs.appBar,
      body: body,
      floatingActionButton: configs.floatingActionButton,
      floatingActionButtonLocation: configs.floatingActionButtonLocation,
      bottomNavigationBar: configs.bottomNavigationBar,
      bottomSheet: configs.bottomSheet,
      drawer: configs.drawer,
      endDrawer: configs.endDrawer,
      backgroundColor: configs.backgroundColor,
      resizeToAvoidBottomInset: configs.resizeToAvoidBottomInset,
      extendBody: configs.extendBody,
      extendBodyBehindAppBar: configs.extendBodyBehindAppBar,
    );
  }
}
