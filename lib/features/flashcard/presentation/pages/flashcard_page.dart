import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../../../../common/widgets/route_placeholder.dart';

@RoutePage()
class FlashcardPage extends StatelessWidget {
  const FlashcardPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const RoutePlaceholder(titleKey: 'route_flashcard');
}
