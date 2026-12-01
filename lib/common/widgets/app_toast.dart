import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/di/injector.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';

enum ToastType { success, error, warning, info }

/// Toast dùng chung, gọi được ở bất cứ đâu (bloc, service...) không cần context.
///
/// ```dart
/// AppToast.success('Đã lưu');
/// AppToast.error(message);
/// ```
///
/// Mỗi lúc chỉ hiện một toast; toast mới thay toast đang hiện.
abstract final class AppToast {
  static const _defaultDuration = Duration(seconds: 3);

  static OverlayEntry? _entry;
  static GlobalKey<_ToastViewState>? _viewKey;
  static Timer? _timer;

  static void success(String message, {Duration? duration}) =>
      show(message, type: ToastType.success, duration: duration);

  static void error(String message, {Duration? duration}) =>
      show(message, type: ToastType.error, duration: duration);

  static void warning(String message, {Duration? duration}) =>
      show(message, type: ToastType.warning, duration: duration);

  static void info(String message, {Duration? duration}) =>
      show(message, type: ToastType.info, duration: duration);

  static void show(
    String message, {
    ToastType type = ToastType.info,
    Duration? duration,
  }) {
    // Không chèn overlay giữa lúc đang build → đợi hết frame.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback(
        (_) => show(message, type: type, duration: duration),
      );
      return;
    }

    final overlay = sl<AppRouter>().navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _removeNow();
    final viewKey = GlobalKey<_ToastViewState>();
    final entry = OverlayEntry(
      builder: (_) =>
          _ToastView(key: viewKey, message: message, type: type, onTap: hide),
    );
    overlay.insert(entry);

    _entry = entry;
    _viewKey = viewKey;
    _timer = Timer(duration ?? _defaultDuration, hide);
  }

  /// Ẩn toast đang hiện (có animation).
  static Future<void> hide() async {
    final entry = _entry;
    final viewKey = _viewKey;
    if (entry == null) return;
    _clear();

    await viewKey?.currentState?.reverse();
    if (entry.mounted) entry.remove();
  }

  static void _removeNow() {
    final entry = _entry;
    _clear();
    if (entry != null && entry.mounted) entry.remove();
  }

  static void _clear() {
    _timer?.cancel();
    _timer = null;
    _entry = null;
    _viewKey = null;
  }
}

class _ToastView extends StatefulWidget {
  final String message;
  final ToastType type;
  final VoidCallback onTap;

  const _ToastView({
    super.key,
    required this.message,
    required this.type,
    required this.onTap,
  });

  @override
  State<_ToastView> createState() => _ToastViewState();
}

class _ToastViewState extends State<_ToastView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  )..forward();

  late final Animation<Offset> _slide = Tween(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  Future<void> reverse() => _controller.reverse();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (widget.type) {
      ToastType.success => (AppColors.success, LucideIcons.checkCircle2),
      ToastType.error => (AppColors.error, LucideIcons.alertCircle),
      ToastType.warning => (AppColors.streak, LucideIcons.alertTriangle),
      ToastType.info => (AppColors.indigo, LucideIcons.info),
    };

    return Positioned(
      top: MediaQuery.paddingOf(context).top + 8,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _slide,
        child: FadeTransition(
          opacity: _controller,
          child: Material(
            color: color,
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: widget.onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Icon(icon, color: AppColors.white, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.message,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
