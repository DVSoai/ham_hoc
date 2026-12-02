import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/common/widgets/course_reference.dart';
import 'package:ham_hoc/shared/domain/entities/course.dart';

void main() {
  testWidgets('course banners keep their crop alignment', (tester) async {
    for (final entry in const {
      Course.korean: Alignment.topCenter,
      Course.chinese: Alignment.center,
      Course.english: Alignment.center,
    }.entries) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(width: 430, child: CourseBanner(entry.key)),
          ),
        ),
      );
      final image = tester.widget<Image>(find.byType(Image));
      expect(image.alignment, entry.value, reason: entry.key.code);
      expect(image.fit, BoxFit.cover);
      expect(tester.takeException(), isNull);
    }
  });
}
