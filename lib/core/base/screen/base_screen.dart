import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'lifecycle_state.dart';

/// Khung chung cho mọi màn: xử lý back (PopScope), style status bar,
/// và các callback vòng đời.
///
/// ```dart
/// return BaseScreen(
///   onResume: () => context.read<HomeCubit>().refresh(),
///   scaffoldBuilder: () => Scaffold(body: ...),
/// );
/// ```
class BaseScreen extends StatefulWidget {
  final Widget Function() scaffoldBuilder;

  final bool canPop;
  final PopInvokedWithResultCallback<Object?>? onPopInvokedWithResult;

  /// Mặc định: icon status bar tối, nền trong suốt (hợp nền sáng của app).
  final SystemUiOverlayStyle? systemUiOverlayStyle;

  final VoidCallback? onFirstFrame;
  final VoidCallback? onResume;
  final VoidCallback? onPause;
  final VoidCallback? onDidPopNext;
  final VoidCallback? onDidPushNext;

  const BaseScreen({
    super.key,
    required this.scaffoldBuilder,
    this.canPop = true,
    this.onPopInvokedWithResult,
    this.systemUiOverlayStyle,
    this.onFirstFrame,
    this.onResume,
    this.onPause,
    this.onDidPopNext,
    this.onDidPushNext,
  });

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends LifecycleState<BaseScreen> {
  @override
  void onFirstFrame() => widget.onFirstFrame?.call();

  @override
  void onResume() => widget.onResume?.call();

  @override
  void onPause() => widget.onPause?.call();

  @override
  void didPopNext() => widget.onDidPopNext?.call();

  @override
  void didPushNext() => widget.onDidPushNext?.call();

  @override
  Widget build(BuildContext context) {
    final overlayStyle =
        (widget.systemUiOverlayStyle ?? SystemUiOverlayStyle.dark).copyWith(
          statusBarColor: Colors.transparent,
        );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: PopScope<Object?>(
        canPop: widget.canPop,
        onPopInvokedWithResult: widget.onPopInvokedWithResult,
        child: widget.scaffoldBuilder(),
      ),
    );
  }
}
