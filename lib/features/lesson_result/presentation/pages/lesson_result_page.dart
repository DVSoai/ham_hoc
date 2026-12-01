import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../../../../common/widgets/route_placeholder.dart';

@RoutePage()
class LessonResultPage extends StatelessWidget {
  const LessonResultPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const RoutePlaceholder(titleKey: 'route_lesson_result');
}
