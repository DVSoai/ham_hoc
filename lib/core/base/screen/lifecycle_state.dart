import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../router/app_route_observer.dart';

/// State có sẵn vòng đời app (pause/resume) và vòng đời route
/// (didPushNext/didPopNext qua [appRouteObserver]).
abstract class LifecycleState<T extends StatefulWidget> extends State<T>
    with WidgetsBindingObserver, RouteAware {
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) onFirstFrame();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null && route != _route) {
      if (_route != null) appRouteObserver.unsubscribe(this);
      _route = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        onPause();
      case AppLifecycleState.resumed:
        onResume();
    }
  }

  /// App chuyển sang không hiển thị (inactive/paused/detached/hidden).
  void onPause() {}

  /// App hiển thị trở lại.
  void onResume() {}

  /// Frame đầu tiên đã render xong.
  void onFirstFrame() {}

  /// Route phía trên vừa pop, màn này hiển thị lại.
  @override
  void didPopNext() {}

  /// Một route mới được push đè lên màn này.
  @override
  void didPushNext() {}
}
