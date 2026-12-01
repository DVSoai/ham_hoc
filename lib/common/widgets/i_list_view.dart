import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';

import 'content_loading.dart';

/// ListView có pull-to-refresh + load more (easy_refresh).
///
/// Dùng cùng [IListMixin]: truyền `controller: cubit.refreshController`.
///
/// ```dart
/// IListView(
///   controller: cubit.refreshController,
///   onRefresh: cubit.refresh,
///   onLoad: cubit.loadMore,
///   enableLoadMore: !state.hasReachedMax,
///   isLoading: state.isLoading,
///   itemCount: state.items.length,
///   itemBuilder: (context, index) => WordTile(state.items[index]),
///   emptyWidget: const Center(child: Text('Chưa có từ nào')),
/// )
/// ```
class IListView extends StatelessWidget {
  /// Bắt buộc `controlFinishRefresh/controlFinishLoad: true` nếu bạn tự gọi
  /// `finishRefresh/finishLoad` (như [IListMixin]). Nếu `null`, easy_refresh
  /// tự kết thúc khi Future của [onRefresh]/[onLoad] hoàn thành.
  final EasyRefreshController? controller;
  final ScrollController? scrollController;

  /// `null` → tắt kéo để làm mới.
  final FutureOr<dynamic> Function()? onRefresh;

  /// `null` hoặc [enableLoadMore] = false → tắt tải thêm.
  final FutureOr<dynamic> Function()? onLoad;
  final bool enableLoadMore;

  /// Tự gọi [onRefresh] khi widget được build lần đầu.
  final bool refreshOnStart;

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// Mặc định là Divider mảnh; đặt [showSeparator] = false để bỏ.
  final Widget? separator;
  final bool showSeparator;

  /// Header/Footer tuỳ chỉnh của easy_refresh (MaterialHeader, CupertinoFooter...).
  final Header? header;
  final Footer? footer;

  /// Hiển thị khi [itemCount] == 0 và không loading; vẫn kéo để làm mới được.
  final Widget? emptyWidget;

  /// Khi true và [itemCount] == 0 → hiển thị [loadingWidget] thay cho list.
  final bool isLoading;
  final Widget? loadingWidget;

  // Layout
  final EdgeInsets? padding;
  final bool shrinkWrap;
  final Axis scrollDirection;

  /// Chỉ áp dụng khi không bật refresh/load (easy_refresh tự cấp physics).
  final ScrollPhysics? physics;

  const IListView({
    super.key,
    this.controller,
    this.scrollController,
    this.onRefresh,
    this.onLoad,
    this.enableLoadMore = false,
    this.refreshOnStart = false,
    required this.itemCount,
    required this.itemBuilder,
    this.separator,
    this.showSeparator = true,
    this.header,
    this.footer,
    this.emptyWidget,
    this.isLoading = false,
    this.loadingWidget,
    this.padding,
    this.shrinkWrap = false,
    this.scrollDirection = Axis.vertical,
    this.physics,
  });

  bool get _canRefresh => onRefresh != null;

  bool get _canLoad => enableLoadMore && onLoad != null;

  @override
  Widget build(BuildContext context) {
    if (!_canRefresh && !_canLoad) {
      return _buildScrollView(context, physics);
    }

    return EasyRefresh.builder(
      controller: controller,
      scrollController: scrollController,
      header: header ?? _defaultHeader(context),
      footer: footer ?? _defaultFooter(context),
      onRefresh: onRefresh,
      onLoad: _canLoad ? onLoad : null,
      refreshOnStart: refreshOnStart && _canRefresh,
      childBuilder: (context, refreshPhysics) =>
          _buildScrollView(context, refreshPhysics),
    );
  }

  Widget _buildScrollView(BuildContext context, ScrollPhysics? physics) {
    if (itemCount == 0 && (isLoading || emptyWidget != null)) {
      return CustomScrollView(
        controller: scrollController,
        physics: physics,
        shrinkWrap: shrinkWrap,
        scrollDirection: scrollDirection,
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: isLoading
                ? loadingWidget ??
                      const ContentSkeleton(blocks: ContentSkeleton.listRows)
                : emptyWidget!,
          ),
        ],
      );
    }

    return ListView.separated(
      controller: scrollController,
      physics: physics,
      shrinkWrap: shrinkWrap,
      scrollDirection: scrollDirection,
      padding: padding,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      separatorBuilder: (context, _) => showSeparator
          ? separator ??
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                )
          : const SizedBox.shrink(),
    );
  }

  Header _defaultHeader(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return ClassicHeader(
      dragText: 'list_pull_to_refresh'.tr(),
      armedText: 'list_release_to_refresh'.tr(),
      readyText: 'list_refreshing'.tr(),
      processingText: 'list_refreshing'.tr(),
      processedText: 'list_refreshed'.tr(),
      failedText: 'list_refresh_failed'.tr(),
      noMoreText: 'list_no_more'.tr(),
      messageText: 'list_last_updated'.tr(),
      textStyle: TextStyle(color: color),
      messageStyle: TextStyle(color: color, fontSize: 12),
      iconTheme: IconThemeData(color: color),
    );
  }

  Footer _defaultFooter(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return ClassicFooter(
      dragText: 'list_pull_to_load'.tr(),
      armedText: 'list_release_to_load'.tr(),
      readyText: 'list_loading'.tr(),
      processingText: 'list_loading'.tr(),
      processedText: 'list_loaded'.tr(),
      failedText: 'list_load_failed'.tr(),
      noMoreText: 'list_no_more'.tr(),
      showMessage: false,
      textStyle: TextStyle(color: color),
      iconTheme: IconThemeData(color: color),
    );
  }
}
