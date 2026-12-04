import 'package:ham_hoc/features/decks/data/datasources/fake_deck_library_repository.dart';
import 'package:ham_hoc/features/decks/presentation/bloc/deck_library_cubit.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:dartz/dartz.dart' show Either, Left, Right;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:ham_hoc/features/lesson_engine/data/asset_lesson_repository.dart';
import 'package:ham_hoc/features/lesson_engine/domain/lesson.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/features/ipa/data/datasources/fake_ipa_datasource.dart';
import 'package:ham_hoc/features/pinyin/data/datasources/fake_pinyin_datasource.dart';
import 'package:ham_hoc/features/hangul/data/datasources/fake_hangul_datasource.dart';
import 'package:ham_hoc/features/placement/data/datasources/fake_placement_assessment_datasource.dart';
import 'package:ham_hoc/features/placement/domain/entities/placement_assessment.dart';
import 'package:ham_hoc/shared/domain/entities/learning_level.dart';
import 'package:ham_hoc/shared/presentation/bloc/learning_preview_cubit.dart';
import 'package:ham_hoc/features/lesson_player/presentation/bloc/lesson_player_state.dart';
import 'package:ham_hoc/app.dart';
import 'package:ham_hoc/shared/data/datasources/device_pronunciation_service.dart';
import 'package:ham_hoc/shared/data/datasources/local_learning_preferences.dart';
import 'package:ham_hoc/shared/data/datasources/fake_learning_statistics_datasource.dart';
import 'package:ham_hoc/shared/data/repositories/preview_learning_preferences_repository.dart';
import 'package:ham_hoc/shared/presentation/course/active_course_cubit.dart';
import 'package:ham_hoc/common/widgets/learning_preview.dart';
import 'package:ham_hoc/features/home/domain/entities/home_content.dart';
import 'package:ham_hoc/shared/domain/entities/course.dart';
import 'package:ham_hoc/shared/domain/repositories/learning_preferences_repository.dart';
import 'package:ham_hoc/common/widgets/learning_widgets.dart'
    show LearningChoice, LearningFlag, PronunciationButton;
import 'package:ham_hoc/common/widgets/content_loading.dart';
import 'package:ham_hoc/core/error/failures.dart';
import 'package:ham_hoc/shared/domain/usecases/load_learning_preview.dart';
import 'package:ham_hoc/shared/domain/repositories/learning_preview_repository.dart';
import 'package:ham_hoc/features/lesson_player/data/datasources/fake_lesson_player_datasource.dart';
import 'package:ham_hoc/features/lesson_player/domain/entities/lesson_player_content.dart';
import 'package:ham_hoc/features/hangul/presentation/bloc/hangul_cubit.dart';
import 'package:ham_hoc/features/lesson_player/presentation/bloc/lesson_player_cubit.dart';
import 'package:ham_hoc/features/wordbook/presentation/bloc/wordbook_cubit.dart';
import 'package:ham_hoc/features/wordbook/domain/entities/wordbook_entry.dart';
import 'package:ham_hoc/features/wordbook/domain/repositories/wordbook_repository.dart';
import 'package:ham_hoc/features/wordbook/domain/usecases/get_wordbook_page.dart';
import 'package:ham_hoc/core/base/screen/app_background.dart';
import 'package:ham_hoc/core/base/screen/base_app_bar.dart';
import 'package:ham_hoc/core/base/screen/base_scaffold.dart';
import 'package:ham_hoc/app/di/injector.dart';
import 'package:ham_hoc/app/router/app_router.dart';
import 'package:ham_hoc/core/localization/app_locales.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestTranslations extends AssetLoader {
  const _TestTranslations();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/vi.json').readAsStringSync())
          as Map<String, dynamic>;
}

class _LessonTestBundle extends CachingAssetBundle {
  _LessonTestBundle(this.assets);
  final Map<String, ByteData> assets;

  @override
  Future<ByteData> load(String key) => SynchronousFuture(assets[key]!);
}

Future<AppRouter> pumpApp(
  WidgetTester tester, {
  LearningPreviewRepository<LessonPlayerContent>? preview,
  WordbookRepository? wordbook,
  bool startAtSplash = false,
  String? initialPath,
  Course? previewCourse,
  Map<String, Object> storedPreferences = const {},
}) async {
  await tester.binding.setSurfaceSize(const Size(390, 844));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  if (initialPath != null) {
    tester.binding.platformDispatcher.defaultRouteNameTestValue = initialPath;
    addTearDown(
      tester.binding.platformDispatcher.clearDefaultRouteNameTestValue,
    );
  }
  final lessonAssets = await tester.runAsync(() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final paths = [
      'AssetManifest.bin',
      ...manifest.listAssets().where(
        (path) => path.startsWith('assets/content/'),
      ),
    ];
    return {for (final path in paths) path: await rootBundle.load(path)};
  });
  SharedPreferences.setMockInitialValues(storedPreferences);
  addTearDown(sl.reset);
  await EasyLocalization.ensureInitialized();
  await configureDependencies();
  await sl.unregister<LessonRepository>();
  sl.registerSingleton<LessonRepository>(
    AssetLessonRepository(_LessonTestBundle(lessonAssets!)),
  );
  if (previewCourse != null) {
    final preferences = PreviewLearningPreferencesRepository.preview(
      LocalLearningPreferences(sl<SharedPreferences>()),
      FakeLearningStatisticsDatasource(),
      previewCourse,
    );
    await sl.unregister<LearningPreferencesRepository>();
    sl.registerSingleton<LearningPreferencesRepository>(preferences);
  }
  if (preview != null) {
    await sl.unregister<LoadLearningPreview<LessonPlayerContent>>();
    sl.registerSingleton(LoadLearningPreview<LessonPlayerContent>(preview));
  }
  if (wordbook != null) {
    await sl.unregister<GetWordbookPage>();
    sl.registerSingleton(GetWordbookPage(wordbook));
  }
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
  final router = sl<AppRouter>();
  if (!startAtSplash) {
    router.replaceAll([const LearningShellRoute()]);
    await tester.pumpAndSettle();
  }
  return router;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('reference datasets preserve the specified sound counts', () async {
    final pinyin = await const FakePinyinDatasource().fetch();
    expect(pinyin.tones.map((tone) => tone.pinyin), ['mā', 'má', 'mǎ', 'mà']);
    expect(
      pinyin.initialGroups.expand((group) => group.entries),
      hasLength(21),
    );
    expect(pinyin.semivowels.map((sound) => sound.symbol), ['y', 'w']);
    expect(pinyin.finalGroups.expand((group) => group.entries), hasLength(35));

    final ipa = await const FakeIpaDatasource().fetch();
    expect(ipa.groups.map((group) => group.sounds.length), [12, 8, 24]);
    expect(
      ipa.groups.last.sounds.map((sound) => sound.symbol),
      contains('/ʒ/'),
    );

    final hangul = await const FakeHangulDatasource().fetch();
    expect(hangul.consonants, hasLength(14));
    expect(hangul.doubleConsonants, hasLength(5));
    expect(hangul.vowels, hasLength(10));
    expect(hangul.compoundVowels, hasLength(11));
  });

  for (final course in Course.values) {
    testWidgets(
      '${course.code} Home and alphabet reference follow ActiveCourse',
      (tester) async {
        final router = await pumpApp(tester, previewCourse: course);
        final (unit, gems, alphabet, section) = switch (course) {
          Course.korean => (
            'Nguyên âm cơ bản',
            '0',
            'Bảng Hangul (Tiếng Hàn)',
            '14 Phụ âm cơ bản',
          ),
          Course.chinese => ('Xin chào', '120', 'Bảng Pinyin', '4 thanh điệu'),
          Course.english => (
            'Hello',
            '120',
            'Bảng IPA',
            'Nguyên âm đơn (12 âm)',
          ),
        };
        expect(find.text('Unit 1 • $unit'), findsOneWidget);
        expect(find.text(gems), findsOneWidget);
        await tester.scrollUntilVisible(find.text('Bài 4'), 250);
        await tester.tap(find.text('Bài 4'));
        await tester.pumpAndSettle();
        if (course == Course.korean) {
          expect(find.text('Đang cập nhật'), findsOneWidget);
          await router.maybePop();
          await tester.pumpAndSettle();
        } else {
          expect(
            find.text('Bài 4 chưa mở khóa. Hãy hoàn thành bài trước.'),
            findsOneWidget,
          );
          await tester.pumpAndSettle(const Duration(seconds: 4));
        }
        await tester.scrollUntilVisible(find.text('Học thêm chủ đề'), 240);
        expect(find.text('Học thêm chủ đề'), findsOneWidget);
        expect(find.text('Ôn tập hôm nay'), findsOneWidget);
        await tester.scrollUntilVisible(find.text('Bảng chữ'), 240);
        await tester.tap(find.text('Bảng chữ'));
        await tester.pumpAndSettle();
        expect(find.text(alphabet), findsOneWidget);
        expect(find.text(section), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'a returning learner with a legacy Chinese choice sees Korean Home',
    (tester) async {
      final router = await pumpApp(
        tester,
        startAtSplash: true,
        storedPreferences: {
          'learning.onboarded': true,
          'learning.language': 'chinese',
          'learning.goalXp': 30,
          'learning.sound': false,
        },
      );
      expect(router.currentPath, '/');
      expect(find.text('Tiếng Hàn'), findsOneWidget);
      expect(find.text('Tiếng Trung'), findsNothing);
      expect(find.text('10 / 30 XP'), findsOneWidget);
      expect(
        (await sl<LearningPreferencesRepository>().read()).settings.sound,
        isFalse,
      );
    },
  );

  testWidgets('Onboarding disables unreleased courses and saves Korean', (
    tester,
  ) async {
    final router = await pumpApp(tester, startAtSplash: true);
    await tester.tap(find.text('Bắt đầu học'));
    await tester.pumpAndSettle();
    expect(find.text('Sắp ra mắt'), findsNWidgets(2));
    for (final label in ['Tiếng Anh', 'Tiếng Trung']) {
      final choice = find.widgetWithText(LearningChoice, label);
      expect(tester.widget<LearningChoice>(choice).onTap, isNull);
    }
    expect(
      tester
          .widget<LearningChoice>(
            find.widgetWithText(LearningChoice, 'Tiếng Hàn'),
          )
          .selected,
      isTrue,
    );
    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();
    expect(
      (await sl<LearningPreferencesRepository>().read())
          .courseSelection
          .activeCourse
          .course,
      Course.korean,
    );
    expect(
      (await sl<LearningPreferencesRepository>().read())
          .courseSelection
          .hasCompletedOnboarding,
      isFalse,
    );
    router.push(DailyGoalRoute());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bắt đầu học'));
    await tester.pumpAndSettle();
    expect(
      (await sl<LearningPreferencesRepository>().read())
          .courseSelection
          .hasCompletedOnboarding,
      isTrue,
    );
    expect(
      (await sl<LearningPreferencesRepository>().read())
          .courseSelection
          .activeCourse
          .enrollment
          .goal,
      'communication',
    );
    expect(sl<SharedPreferences>().getString('learning.course'), 'vi-ko');
    expect(router.currentPath, '/');
    expect(find.text('Tiếng Hàn'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  test(
    'a failed utterance does not poison the queue and sound off skips playback',
    () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = PreviewLearningPreferencesRepository(
        LocalLearningPreferences(await SharedPreferences.getInstance()),
        FakeLearningStatisticsDatasource(),
      );
      final speech = DevicePronunciationService(preferences);
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      const channel = MethodChannel('flutter_tts');
      final spoken = <String>[];
      final locales = <String>[];

      messenger.setMockMethodCallHandler(channel, (call) async {
        switch (call.method) {
          case 'isLanguageAvailable':
            return true;
          case 'setLanguage':
            locales.add(call.arguments as String);
            return 1;
          case 'speak':
            final text = call.arguments as String;
            if (text == 'fails') throw StateError('unexpected failure');
            spoken.add(text);
            return 1;
          default:
            return 1;
        }
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final first = speech.speak('fails', 'en-GB');
      final next = speech.speak('ready', 'en-GB');
      expect(await first, isFalse);
      expect(await next, isTrue);
      await preferences.setSound(false);
      expect(await speech.speak('muted', 'en-GB'), isFalse);
      await preferences.setSound(true);
      expect(await speech.speak('again', 'zh-CN'), isTrue);
      expect(spoken, ['ready', 'again']);
      expect(locales, ['en-GB', 'en-GB', 'zh-CN']);
    },
  );

  testWidgets('the speaker takes its locale from the lesson', (tester) async {
    final lesson = _RetryPreview();
    final router = await pumpApp(tester, preview: lesson);
    router.push(LessonPlayerRoute());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump();
    lesson.pending.complete(
      const Right(
        LessonPlayerContent(
          language: Course.english,
          number: 1,
          total: 1,
          unitNumber: 1,
          unitTitle: 'Preview',
          question: 'What is this?',
          word: 'apple',
          illustration: 'apple',
          answers: [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      (await sl<LearningPreferencesRepository>().read())
          .courseSelection
          .activeCourse
          .course,
      Course.korean,
    );
    final speaker = tester.widget<PronunciationButton>(
      find.byType(PronunciationButton),
    );
    expect(speaker.text, 'apple');
    expect(speaker.locale, 'en-GB');
  });

  testWidgets('the mobile paths render with the shared screen widgets', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    const paths = {
      '/': 'Chào mừng, Bạn học!',
      '/onboarding': 'Bạn muốn học ngôn ngữ nào?',
      '/placement': 'Bạn đã biết một chút chưa?',
      '/daily-goal': 'Mục tiêu học tập của bạn là gì?',
      '/vocabulary': 'Từ mới 1/5',
      '/grammar': 'Cấu trúc SOV',
      '/lesson-preview': 'Câu 1 / 10',
      '/lesson-result': '+20 XP',
      '/hangul': '14 Phụ âm cơ bản',
      '/pinyin': 'cây gai dầu',
      '/ipa': 'Bảng IPA',
      '/review': 'Chọn chế độ ôn tập',
      '/writing': 'Luyện viết chữ Hán 马',
      '/story': 'Hội thoại: Ở quán cà phê',
      '/flashcard': '12 từ cần ôn hôm nay',
      '/wordbook': 'Unit 1 · Làm quen (3 từ)',
      '/profile': 'Bạn học',
      '/splash': 'Bắt đầu học',
      '/learning-path': 'Unit 1 · Nguyên âm cơ bản',
      '/settings': 'Tải nội dung ngoại tuyến',
    };
    for (final entry in paths.entries) {
      if (entry.key != '/') {
        router.pushPath(entry.key);
        await tester.pumpAndSettle();
      }
      expect(find.text(entry.value), findsOneWidget, reason: entry.key);
      expect(find.byType(AppBackground), findsOneWidget, reason: entry.key);
      expect(find.byType(BaseAppBar), findsOneWidget, reason: entry.key);
      final isTab = [
        '/',
        '/hangul',
        '/pinyin',
        '/ipa',
        '/review',
        '/wordbook',
        '/profile',
      ].contains(entry.key);
      expect(
        find.byType(BaseScaffold),
        findsNWidgets(isTab ? 2 : 1),
        reason: entry.key,
      );
      expect(find.byType(NavigationBar), isTab ? findsOneWidget : findsNothing);
      expect(tester.takeException(), isNull, reason: entry.key);
      if (['/hangul', '/pinyin', '/ipa'].contains(entry.key)) {
        await tester.tap(find.byTooltip('Quay lại'));
        await tester.pumpAndSettle();
      } else if (entry.key != '/') {
        await router.maybePop();
        await tester.pumpAndSettle();
        if (entry.key == '/lesson-preview') {
          await tester.tap(find.text('Thoát'));
          await tester.pumpAndSettle();
        }
      }
    }
  });

  for (final path in ['/hangul', '/pinyin', '/ipa']) {
    testWidgets('cold link $path opens in Học and Back reveals Home', (
      tester,
    ) async {
      final router = await pumpApp(
        tester,
        startAtSplash: true,
        initialPath: path,
      );
      expect(router.currentPath, path);
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        0,
      );
      if (path == '/ipa') {
        await tester.binding.handlePopRoute();
      } else {
        await tester.tap(find.byTooltip('Quay lại'));
      }
      await tester.pumpAndSettle();
      expect(router.currentPath, '/');
      expect(find.text('Chào mừng, Bạn học!'), findsOneWidget);
    });
  }

  testWidgets('unavailable Flashcard is disabled in the review tab', (
    tester,
  ) async {
    final router = await pumpApp(tester, previewCourse: Course.english);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Ôn tập'));
    await tester.pumpAndSettle();
    final tile = tester.widget<ListTile>(
      find.widgetWithText(ListTile, 'Flashcard'),
    );
    expect(tile.enabled, isFalse);
    expect(tile.onTap, isNull);
    expect(find.text('Sắp ra mắt'), findsOneWidget);
    expect(find.text('Thử lại'), findsNothing);
    expect(router.currentPath, '/review');
  });

  testWidgets('Home still opens its lesson and learning path', (tester) async {
    final router = await pumpApp(tester);
    await tester.tap(find.byTooltip('Bắt đầu học').first);
    await tester.pumpAndSettle();
    expect(router.currentPath, '/lesson-player');
    await router.maybePop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Thoát'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Bài 2').hitTestable(), 240);
    await tester.tap(find.text('Bài 2'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/lesson-player');
    await router.maybePop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Thoát'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Lộ trình học'), 240);
    await tester.tap(find.text('Lộ trình học'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/learning-path');
  });

  testWidgets('unavailable course content has no retry or load error', (
    tester,
  ) async {
    final router = await pumpApp(tester, previewCourse: Course.english);
    for (final path in [
      '/learning-path',
      '/flashcard',
      '/wordbook',
      '/placement',
      '/placement-test',
    ]) {
      router.pushPath(path);
      await tester.pumpAndSettle();
      expect(find.text('Đang cập nhật'), findsOneWidget, reason: path);
      expect(find.text('Thử lại'), findsNothing, reason: path);
      expect(find.byType(ContentLoadError), findsNothing, reason: path);
      await router.maybePop();
      await tester.pumpAndSettle();
    }
  });

  for (final course in [Course.english, Course.chinese]) {
    testWidgets('${course.code} cannot load Korean assessment content', (
      tester,
    ) async {
      final router = await pumpApp(tester, previewCourse: course);
      for (final path in ['/placement-test', '/lesson-player']) {
        router.pushPath(path);
        await tester.pumpAndSettle();
        expect(find.text('Đang cập nhật'), findsOneWidget, reason: path);
        expect(find.text('Thử lại'), findsNothing, reason: path);
        expect(find.text('사과 có nghĩa là gì?'), findsNothing);
      }
      expect(find.text('Câu 10/10'), findsOneWidget);
      await tester.tap(find.text('Học khóa khác'));
      await tester.pumpAndSettle();
      expect(router.currentPath, '/onboarding');
    });
  }

  testWidgets(
    'Profile centers three equal columns and renders both badge assets at 430 px',
    (tester) async {
      await pumpApp(tester);
      await tester.binding.setSurfaceSize(const Size(430, 932));
      await tester.tap(find.widgetWithText(NavigationDestination, 'Hồ sơ'));
      await tester.pumpAndSettle();

      final values = ['120 XP', '3 ngày', '12 từ'];
      final labels = ['Tổng XP', 'Streak học', 'Số từ đã học'];
      final centers = <double>[];
      for (var index = 0; index < values.length; index++) {
        final value = tester.getRect(find.text(values[index]));
        final label = tester.getRect(find.text(labels[index]));
        expect(label.center.dx, closeTo(value.center.dx, 0.5));
        expect(label.top, greaterThan(value.top));
        centers.add(value.center.dx);
      }
      final width = centers[1] - centers[0];
      expect(centers[2] - centers[1], closeTo(width, 0.5));
      for (var index = 0; index < values.length; index++) {
        for (final text in [values[index], labels[index]]) {
          final bounds = tester.getRect(find.text(text));
          expect(bounds.left, greaterThanOrEqualTo(centers[index] - width / 2));
          expect(bounds.right, lessThanOrEqualTo(centers[index] + width / 2));
        }
      }
      for (final asset in ['badge_streak', 'badge_unit']) {
        final path = 'assets/images/design/$asset.webp';
        final badge = find.byWidgetPredicate(
          (widget) =>
              widget is Image &&
              widget.image is AssetImage &&
              (widget.image as AssetImage).assetName == path,
        );
        expect(badge, findsOneWidget);
        expect(tester.getSize(badge).height, 96);
        await tester.runAsync(() async {
          final data = await rootBundle.load(path);
          final codec = await ui.instantiateImageCodec(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          );
          final frame = await codec.getNextFrame();
          expect(frame.image.width, greaterThan(100));
          frame.image.dispose();
          codec.dispose();
        });
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('unavailable Profile keeps account and course settings usable', (
    tester,
  ) async {
    final router = await pumpApp(tester, previewCourse: Course.english);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Hồ sơ'));
    await tester.pumpAndSettle();

    expect(find.text('Bạn học'), findsOneWidget);
    expect(find.text('120 XP'), findsOneWidget);
    expect(find.text('Đang cập nhật'), findsOneWidget);
    expect(find.text('Thử lại'), findsNothing);
    expect(find.text('Huy hiệu đã đạt'), findsNothing);
    await tester.scrollUntilVisible(find.text('Ngôn ngữ').hitTestable(), 200);
    expect(find.text('Mục tiêu ngày'), findsOneWidget);
    expect(find.text('Nhắc nhở'), findsOneWidget);
    await tester.tap(find.text('Ngôn ngữ').hitTestable());
    await tester.pumpAndSettle();
    expect(router.currentPath, '/onboarding');
  });

  testWidgets(
    'Home skips sound changes and rebuilds for daily XP goal changes',
    (tester) async {
      await pumpApp(tester);
      final preview = find.byType(LearningPreview<HomeContent>);
      final before = tester.widget(preview);
      final cubit = tester.element(preview).read<ActiveCourseCubit>();
      await cubit.setSound(false);
      await tester.pumpAndSettle();
      expect(tester.widget(preview), same(before));

      await cubit.setGoal(30, 1200, true);
      await tester.pumpAndSettle();
      expect(find.text('10 / 30 XP'), findsOneWidget);
      expect(tester.widget(preview), isNot(same(before)));
    },
  );

  testWidgets('splash starts the onboarding flow', (tester) async {
    final router = await pumpApp(tester, startAtSplash: true);
    expect(router.currentPath, '/splash');
    await tester.tap(find.text('Bắt đầu học'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/onboarding');
    expect(find.text('Bạn muốn học ngôn ngữ nào?'), findsOneWidget);
  });

  testWidgets('onboarding shows all three decodable bundled flags', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    router.push(const OnboardingRoute());
    await tester.pumpAndSettle();
    final flags = tester.widgetList<LearningFlag>(find.byType(LearningFlag));
    expect(flags.map((flag) => flag.country), ['gb', 'kr', 'cn']);
    expect(flags.every((flag) => flag.size == 42), isTrue);
    await tester.runAsync(() async {
      for (final flag in flags) {
        final asset = await rootBundle.load(
          'assets/images/flags/${flag.country}.png',
        );
        final codec = await ui.instantiateImageCodec(
          asset.buffer.asUint8List(asset.offsetInBytes, asset.lengthInBytes),
        );
        final frame = await codec.getNextFrame();
        expect(frame.image.width, 320);
        frame.image.dispose();
        codec.dispose();
      }
    });
    expect(tester.takeException(), isNull);
  });

  testWidgets('the lesson check button requires an answer', (tester) async {
    final router = await pumpApp(tester);
    router.push(LessonPlayerRoute());
    await tester.pumpAndSettle();

    final check = find.widgetWithText(FilledButton, 'Kiểm tra');
    final cubit = tester.element(check).read<LessonPlayerCubit>();
    final apple = find.text('Quả táo');
    expect(apple, findsOneWidget);
    expect(tester.widget<FilledButton>(check).onPressed, isNull);
    expect(find.byIcon(LucideIcons.circleDot), findsNothing);

    await tester.ensureVisible(find.text('Quả cam'));
    await tester.tap(find.text('Quả cam'));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(check).onPressed, isNotNull);
    expect(find.byIcon(LucideIcons.circleDot), findsOneWidget);

    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(find.text('Đáp án đúng là…'), findsOneWidget);
    expect(find.text('사과 nghĩa là quả táo.'), findsOneWidget);
    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();
    expect(find.text('Câu 2 / 10'), findsOneWidget);
    expect(cubit.state.hearts, 4);

    await tester.ensureVisible(find.text('Cơm'));
    await tester.tap(find.text('Cơm'));
    await tester.pumpAndSettle();
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(find.text('Chính xác!'), findsOneWidget);
    expect(find.text('+10 XP'), findsOneWidget);
    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();

    await router.maybePop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Thoát'));
    await tester.pumpAndSettle();
    router.push(const LessonPlayerRoute());
    await tester.pumpAndSettle();
    final reopenedCubit = tester.element(check).read<LessonPlayerCubit>();
    expect(reopenedCubit, isNot(same(cubit)));
    expect(tester.widget<FilledButton>(check).onPressed, isNull);
  });

  test(
    'placement thresholds require lower groups, round up and cap at L1',
    () async {
      final assessment = await const FakePlacementAssessmentDatasource()
          .fetch();
      final correct = assessment.questions
          .map((question) => question.correctIndex)
          .toList();
      expect(assessment.groups.map((group) => group.questions.length), [
        3,
        3,
        2,
        2,
      ]);
      expect(assessment.score(correct).recommended, LearningLevel.l1);
      final partial = [...correct]..[6] = -1;
      expect(assessment.score(partial).groups[2].passed, isFalse);
      final failedLower = [...correct]
        ..[0] = -1
        ..[1] = -1;
      expect(assessment.score(failedLower).recommended, LearningLevel.l0);
    },
  );

  testWidgets(
    'placement submits ten questions and saves the recommended level',
    (tester) async {
      final router = await pumpApp(tester);
      router.push(const PlacementRoute());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Làm bài kiểm tra'));
      await tester.pumpAndSettle();
      final data = tester
          .element(find.text('Câu hỏi mẫu tiếng Hàn'))
          .read<LearningPreviewCubit<PlacementAssessment>>()
          .state
          .data!;
      for (final question in data.questions) {
        await tester.tap(find.text(question.choices[question.correctIndex]));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FilledButton, 'Tiếp tục'));
        await tester.pumpAndSettle();
      }
      expect(router.currentPath, '/placement-result');
      expect(find.text('Trình độ của bạn: L1'), findsOneWidget);
      final start = find.widgetWithText(FilledButton, 'Bắt đầu học');
      await tester.scrollUntilVisible(start.hitTestable(), 180);
      await tester.tap(start);
      await tester.pumpAndSettle();
      expect(router.currentPath, '/daily-goal');
      await tester.tap(start);
      await tester.pumpAndSettle(const Duration(seconds: 4));
      expect(sl<SharedPreferences>().getString('learning.level.vi-ko'), 'l1');
    },
  );

  testWidgets(
    'lesson confirms exit, refills hearts with gems and reaches unit result',
    (tester) async {
      final router = await pumpApp(tester);
      router.push(const LessonPlayerRoute());
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Thoát bài học?'), findsOneWidget);
      await tester.tap(find.text('Tiếp tục học'));
      await tester.pumpAndSettle();

      final check = find.widgetWithText(FilledButton, 'Kiểm tra');
      final context = tester.element(check);
      final cubit = context.read<LessonPlayerCubit>();
      final data = context
          .read<LearningPreviewCubit<LessonPlayerContent>>()
          .state
          .data!;
      for (var index = 0; index < 5; index++) {
        final answer = LessonPlayerCubit.questionAt(data, index).correctIndex;
        cubit.select(
          (answer + 1) %
              LessonPlayerCubit.questionAt(data, index).answers.length,
        );
        cubit.check(data);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tiếp tục'));
        await tester.pumpAndSettle();
      }
      expect(cubit.state.phase, LessonPhase.outOfHearts);
      expect(find.text('Hết tim rồi!'), findsOneWidget);
      final buy = find.text('Mua thêm tim');
      await tester.scrollUntilVisible(buy.hitTestable(), 180);
      await tester.tap(buy);
      await tester.pumpAndSettle();
      expect(cubit.state.hearts, 5);
      expect(cubit.state.gems, 70);
      for (var index = 5; index < 10; index++) {
        cubit.select(LessonPlayerCubit.questionAt(data, index).correctIndex);
        cubit.check(data);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tiếp tục'));
        await tester.pumpAndSettle();
      }
      expect(router.currentPath, '/unit-result');
      expect(find.text('Hoàn thành Unit 1!'), findsOneWidget);
      expect(find.text('Điểm số\n50 / 100'), findsOneWidget);
      final replay = find.text('Ôn lại');
      await tester.scrollUntilVisible(replay.hitTestable(), 180);
      await tester.tap(replay);
      await tester.pumpAndSettle();
      expect(router.currentPath, '/lesson-preview');
      final reopened = tester.element(check).read<LessonPlayerCubit>();
      expect(reopened, isNot(same(cubit)));
      expect(reopened.state.gems, 70);
      expect(reopened.state.hearts, 5);
    },
  );

  test('saving one homonym keeps the other sense separate', () async {
    final repository = FakeDeckLibraryRepository();
    final cubit = DeckLibraryCubit(repository, Course.korean);
    addTearDown(cubit.close);
    final homonyms = cubit.catalog.where((word) => word.word == '배');
    final pear = homonyms.singleWhere((word) => word.meaning == 'Quả lê');
    final boat = homonyms.singleWhere((word) => word.meaning == 'Con thuyền');
    expect(pear.id, isNot(boat.id));

    cubit.toggleSaved(pear.id);
    cubit.saveNote(pear.id, 'Trái cây');
    cubit.toggleSelection(pear.id);
    expect(cubit.createDeck('Trái cây', cubit.catalog), isTrue);

    final reopened = DeckLibraryCubit(repository, Course.korean);
    addTearDown(reopened.close);
    expect(reopened.savedWords, contains(pear));
    expect(reopened.savedWords, isNot(contains(boat)));
    expect(reopened.notedWords, contains(pear));
    expect(reopened.notedWords, isNot(contains(boat)));
    expect(reopened.state.library.notes[pear.id], 'Trái cây');
    expect(reopened.state.library.notes[boat.id], isNull);
    final deck = reopened.state.library.decks.single;
    expect(deck.wordIds, [pear.id]);
    expect(reopened.wordsFor(deck), [pear]);
  });

  testWidgets('wordbook can edit a note and study a user-created deck', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Từ vựng'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Bộ thẻ và ghi chú'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/study-decks');
    expect(find.text('Từ đã lưu ☆'), findsOneWidget);

    final note = find.byTooltip('Ghi chú 밥');
    await tester.scrollUntilVisible(note.hitTestable(), 180);
    await tester.tap(note);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Ghi chú mới');
    await tester.tap(find.widgetWithText(FilledButton, 'Lưu'));
    await tester.pumpAndSettle();
    expect(find.text('Ghi chú mới'), findsOneWidget);

    final create = find.widgetWithText(OutlinedButton, 'Tạo bộ thẻ');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Bộ thẻ thử');
    await tester.tap(find.widgetWithText(CheckboxListTile, '밥'));
    await tester.tap(find.widgetWithText(FilledButton, 'Tạo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bộ thẻ thử'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/study-deck');
    await tester.tap(find.text('Lật thẻ'));
    await tester.pumpAndSettle();
    expect(find.text('Cơm'), findsOneWidget);
    await tester.tap(find.text('Đã nhớ'));
    await tester.pumpAndSettle();
    expect(find.text('Đã hoàn thành bộ thẻ'), findsOneWidget);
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
    router.push(DailyGoalRoute(showXpSettings: true));
    await tester.pumpAndSettle();
    final defaultOption = find.widgetWithText(LearningChoice, '20 XP');
    expect(tester.widget<LearningChoice>(defaultOption).selected, isTrue);
    final nextOption = find.widgetWithText(LearningChoice, '30 XP');
    await tester.ensureVisible(nextOption);
    await tester.tap(nextOption);
    await tester.pumpAndSettle();
    expect(tester.widget<LearningChoice>(nextOption).selected, isTrue);
    await tester.tap(find.text('Bắt đầu học'));
    await tester.pumpAndSettle();

    const message = 'Đã chọn mục tiêu 30 XP mỗi ngày.';
    expect(find.text(message), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text(message), findsNothing);
  });

  testWidgets(
    'a mounted tab is visible on the first switch frame without a fade',
    (tester) async {
      await pumpApp(tester);
      final bar = find.byType(NavigationBar);
      final tabs = tester.element(bar).tabsRouter;
      // Let the lazy tab construct its nested navigator before checking a switch.
      tabs.setActiveIndex(1);
      await tester.pumpAndSettle();
      tabs.setActiveIndex(0);
      await tester.pumpAndSettle();
      tabs.setActiveIndex(1);
      await tester.pump();

      final title = find.text('Chọn chế độ ôn tập');
      expect(title, findsOneWidget);
      expect(
        find.ancestor(
          of: title,
          matching: find.byWidgetPredicate(
            (widget) => widget is FadeTransition && widget.opacity.value < 1,
          ),
        ),
        findsNothing,
      );
    },
  );

  testWidgets('four tabs retain independent routers and state on Back', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    Future<void> openTab(String label) async {
      await tester.tap(find.widgetWithText(NavigationDestination, label));
      await tester.pumpAndSettle();
    }

    StackRouter stackFor(String label) =>
        tester.element(find.text(label)).router;

    final home = stackFor('Chào mừng, Bạn học!');
    await tester.scrollUntilVisible(find.text('Bảng chữ'), 260);
    await tester.tap(find.text('Bảng chữ'));
    await tester.pumpAndSettle();
    final alphabet = stackFor('Bảng Hangul (Tiếng Hàn)');
    final hangulCubit = tester
        .element(find.text('Bảng Hangul (Tiếng Hàn)'))
        .read<HangulCubit>();
    await tester.tap(find.text('Nguyên âm (10)'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Bảng Pinyin'), findsNothing);
    expect(find.text('Batchim'), findsOneWidget);
    await tester.tap(find.text('Batchim'));
    await tester.pumpAndSettle();
    expect(find.text('Batchim (phụ âm cuối)'), findsOneWidget);
    await tester.tap(find.text('Nguyên âm (10)'));
    await tester.pumpAndSettle();
    expect(find.text('10 Nguyên âm cơ bản'), findsOneWidget);

    await openTab('Ôn tập');
    final review = stackFor('Chọn chế độ ôn tập');
    await tester.tap(find.text('Flashcard'));
    await tester.pumpAndSettle();
    expect(router.currentPath, '/flashcard');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(stackFor('Chọn chế độ ôn tập'), same(review));

    await openTab('Từ vựng');
    final wordbook = stackFor('Sổ từ của tôi');
    final wordbookCubit = tester
        .element(find.byType(TextField))
        .read<WordbookCubit>();
    await tester.enterText(find.byType(TextField), '좋아해요');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Ôn tập flashcard'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text ??
          tester
              .widget<EditableText>(find.byType(EditableText))
              .controller
              .text,
      '좋아해요',
    );
    expect(find.text('Quả táo'), findsNothing);

    await openTab('Hồ sơ');
    final profile = stackFor('Bạn học');
    expect(alphabet, same(home));
    expect({home, review, wordbook, profile}, hasLength(4));
    expect(await router.maybePopTop(), isTrue);
    await tester.pumpAndSettle();
    expect(router.currentPath, '/hangul');
    expect(stackFor('Bảng Hangul (Tiếng Hàn)'), same(alphabet));
    expect(
      tester.element(find.text('Bảng Hangul (Tiếng Hàn)')).read<HangulCubit>(),
      same(hangulCubit),
    );
    expect(find.text('10 Nguyên âm cơ bản'), findsOneWidget);
    await openTab('Từ vựng');
    expect(stackFor('Sổ từ của tôi'), same(wordbook));
    expect(
      tester.element(find.byType(TextField)).read<WordbookCubit>(),
      same(wordbookCubit),
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text ??
          tester
              .widget<EditableText>(find.byType(EditableText))
              .controller
              .text,
      '좋아해요',
    );
    await openTab('Hồ sơ');
    expect(stackFor('Bạn học'), same(profile));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(hangulCubit.isClosed, isTrue);
    expect(wordbookCubit.isClosed, isTrue);
  });

  testWidgets('learning preview shows shimmer, error and a working retry', (
    tester,
  ) async {
    final source = _RetryPreview();
    final router = await pumpApp(tester, preview: source);
    router.push(LessonPlayerRoute());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump();
    expect(find.byType(ContentSkeleton), findsOneWidget);
    expect(find.text('Kiểm tra'), findsNothing);

    source.pending.complete(const Left(UnexpectedFailure()));
    await tester.pumpAndSettle();
    expect(find.text('Không tải được nội dung.'), findsOneWidget);
    await tester.tap(find.text('Thử lại'));
    await tester.pump();
    expect(find.byType(ContentSkeleton), findsOneWidget);
    final sample = const FakeLessonPlayerDatasource().fetch();
    await tester.pump(const Duration(milliseconds: 300));
    source.pending.complete(Right(await sample));
    await tester.pumpAndSettle();
    expect(find.text('사과 có nghĩa là gì?'), findsOneWidget);
  });
  testWidgets(
    'wordbook replaces shimmer with retry on an initial fetch error',
    (tester) async {
      await pumpApp(tester, wordbook: _RetryWordbook());
      await tester.tap(find.widgetWithText(NavigationDestination, 'Từ vựng'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ContentSkeleton), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      await tester.pumpAndSettle();
      expect(find.text('Không tải được sổ từ.'), findsWidgets);
      await tester.tap(find.text('Thử lại'));
      await tester.pump();
      expect(find.byType(ContentSkeleton), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('Quả táo'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 4));
    },
  );
}

class _RetryPreview implements LearningPreviewRepository<LessonPlayerContent> {
  late Completer<Either<Failure, LessonPlayerContent>> pending;

  @override
  Future<Either<Failure, LessonPlayerContent>> fetch() {
    pending = Completer<Either<Failure, LessonPlayerContent>>();
    return pending.future;
  }
}

class _RetryWordbook implements WordbookRepository {
  bool _failed = false;

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!_failed) {
      _failed = true;
      return const Left(UnexpectedFailure());
    }
    return const Right([
      WordbookEntry(
        id: 'ko-test-1',
        language: Course.korean,
        word: '사과',
        romanization: 'sa-gwa',
        meaning: 'Quả táo',
        unit: 1,
      ),
    ]);
  }
}
