import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/app.dart';
import 'package:ham_hoc/core/base/screen/app_background.dart';
import 'package:ham_hoc/core/base/screen/base_app_bar.dart';
import 'package:ham_hoc/core/base/screen/base_scaffold.dart';
import 'package:ham_hoc/core/di/injector.dart';
import 'package:ham_hoc/core/router/app_router.dart';
import 'package:ham_hoc/core/localization/app_locales.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestTranslations extends AssetLoader {
  const _TestTranslations();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/vi.json').readAsStringSync())
          as Map<String, dynamic>;
}

Future<AppRouter> pumpApp(WidgetTester tester) async {
  await tester.binding.setSurfaceSize(const Size(390, 844));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  SharedPreferences.setMockInitialValues({});
  addTearDown(sl.reset);
  await EasyLocalization.ensureInitialized();
  await configureDependencies();
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      startLocale: AppLocales.vi,
      fallbackLocale: AppLocales.vi,
      path: AppLocales.translationsPath,
      assetLoader: const _TestTranslations(),
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
  return sl<AppRouter>();
}

void main() {
  testWidgets('the 15 mobile paths render with the shared screen widgets', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    const paths = {
      '/': 'Lộ trình học',
      '/onboarding': 'Bạn muốn học ngôn ngữ nào?',
      '/placement': 'Bạn đã biết một chút chưa?',
      '/daily-goal': 'Chọn mục tiêu học tập',
      '/vocabulary': 'Từ mới 1/5',
      '/grammar': 'Cấu trúc SOV',
      '/lesson-player': 'Câu 4 / 10',
      '/lesson-result': '9/10 = 90%',
      '/hangul': '14 Phụ âm cơ bản',
      '/pinyin': 'cây gai dầu',
      '/writing': 'Luyện viết chữ Hán 马',
      '/story': 'Ở quán cà phê',
      '/flashcard': '12 từ cần ôn hôm nay',
      '/wordbook': 'Bạn đã học được 3 từ',
      '/profile': 'Bạn học',
    };
    for (final entry in paths.entries) {
      if (entry.key != '/') {
        router.pushPath(entry.key);
        await tester.pumpAndSettle();
      }
      expect(find.text(entry.value), findsOneWidget, reason: entry.key);
      expect(find.byType(AppBackground), findsOneWidget, reason: entry.key);
      expect(find.byType(BaseAppBar), findsOneWidget, reason: entry.key);
      expect(find.byType(BaseScaffold), findsOneWidget, reason: entry.key);
      expect(tester.takeException(), isNull, reason: entry.key);
      if (entry.key != '/') {
        await router.maybePop();
        await tester.pumpAndSettle();
      }
    }
  });

  testWidgets('the lesson check button requires an answer', (tester) async {
    final router = await pumpApp(tester);
    router.push(LessonPlayerRoute());
    await tester.pumpAndSettle();

    final check = find.widgetWithText(FilledButton, 'Kiểm tra');
    final apple = find.text('Quả táo');
    expect(apple, findsOneWidget);
    expect(tester.widget<FilledButton>(check).onPressed, isNull);
    expect(find.byIcon(Icons.radio_button_checked), findsNothing);

    await tester.ensureVisible(find.text('Quả cam'));
    await tester.tap(find.text('Quả cam'));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(check).onPressed, isNotNull);
    expect(find.byIcon(Icons.radio_button_checked), findsOneWidget);

    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(find.text('Hoàn thành bài học!'), findsOneWidget);
  });

  testWidgets('the flashcard only shows the meaning after flipping', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    router.push(const FlashcardRoute());
    await tester.pumpAndSettle();

    expect(find.text('사과'), findsOneWidget);
    expect(find.text('Quả táo'), findsNothing);
    await tester.tap(find.text('Chạm để lật thẻ xem nghĩa'));
    await tester.pumpAndSettle();
    expect(find.text('사과'), findsNothing);
    expect(find.text('Quả táo'), findsOneWidget);
    await tester.tap(find.text('Xem mặt trước'));
    await tester.pumpAndSettle();
    expect(find.text('Quả táo'), findsNothing);
  });

  testWidgets('the writing animation advances through three strokes', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    router.push(const WritingRoute());
    await tester.pumpAndSettle();

    expect(find.text('Nét 1/3'), findsOneWidget);
    await tester.tap(find.text('Xem thứ tự nét'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1200));
    expect(find.text('Nét 2/3'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Nét 3/3'), findsOneWidget);
  });

  testWidgets('applying the daily goal uses the shared toast', (tester) async {
    final router = await pumpApp(tester);
    router.push(const DailyGoalRoute());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bắt đầu học'));
    await tester.pumpAndSettle();

    const message = 'Đã chọn mục tiêu 20 XP mỗi ngày.';
    expect(find.text(message), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text(message), findsNothing);
  });

  testWidgets('bottom navigation opens the alphabet and wordbook tabs', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Bảng chữ'));
    await tester.pumpAndSettle();
    expect(find.text('Bảng Hangul (Tiếng Hàn)'), findsOneWidget);

    await tester.tap(find.text('Sổ từ'));
    await tester.pumpAndSettle();
    expect(find.text('Thích'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '좋아해요');
    await tester.pumpAndSettle();
    expect(find.text('Thích'), findsOneWidget);
    expect(find.text('Quả táo'), findsNothing);
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });
}
