import 'package:flutter/widgets.dart';

/// Observer dùng chung để [LifecycleState] nhận didPushNext / didPopNext.
final RouteObserver<ModalRoute<dynamic>> appRouteObserver =
    RouteObserver<ModalRoute<dynamic>>();
