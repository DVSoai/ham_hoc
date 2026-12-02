import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/common/widgets/content_loading.dart';
import 'package:ham_hoc/common/widgets/exercise_progress.dart';
import 'package:ham_hoc/features/exercise_renderers/data/datasources/fake_exercise_renderer_datasource.dart';
import 'package:ham_hoc/features/exercise_renderers/presentation/widgets/choice_renderers.dart';
import 'package:ham_hoc/features/exercise_renderers/presentation/widgets/exercise_items.dart';
import 'package:ham_hoc/features/exercise_renderers/presentation/widgets/match_pairs_renderer.dart';
import 'package:ham_hoc/features/exercise_renderers/presentation/widgets/sentence_renderers.dart';
import 'package:ham_hoc/features/exercise_renderers/presentation/widgets/syllable_build_renderer.dart';

typedef Samples = FakeExerciseRendererDatasource;

List<ExerciseItem> items(List<String> labels) => [
  for (final label in labels) ExerciseItem(id: label, label: label),
];

final fruit = [
  for (var index = 0; index < Samples.fruitIds.length; index++)
    ExerciseItem(
      id: Samples.fruitIds[index],
      label: Samples.fruitWords[index],
      art: Samples.fruitArt[index],
    ),
];

Future<void> show(WidgetTester tester, Widget child) async {
  await tester.binding.setSurfaceSize(const Size(390, 844));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

final check = find.widgetWithText(FilledButton, 'Kiểm tra');

void main() {
  testWidgets('choose word shows the meaning and submits the selected ID', (
    tester,
  ) async {
    final selected = ValueNotifier<String?>(null);
    addTearDown(selected.dispose);
    String? submitted;
    await show(
      tester,
      ValueListenableBuilder<String?>(
        valueListenable: selected,
        builder: (context, current, _) => ChooseWordRenderer(
          meaning: Samples.fruitMeanings.first,
          art: Samples.fruitArt.first,
          options: fruit,
          selectedId: current,
          onSelect: (id) => selected.value = id,
          onCheck: () => submitted = current,
        ),
      ),
    );
    expect(find.text('Quả táo'), findsOneWidget);
    expect(tester.widget<FilledButton>(check).onPressed, isNull);
    await tester.tap(find.text('사과'));
    await tester.pump();
    await tester.tap(check);
    expect(submitted, 'apple');
  });

  testWidgets('listening exposes both speeds and keeps meanings hidden', (
    tester,
  ) async {
    final requests = <String>[];
    await show(
      tester,
      ListenChooseRenderer(
        options: fruit,
        selectedId: null,
        onSelect: requests.add,
        onListen: () => requests.add('normal'),
        onListenSlowly: () => requests.add('slow'),
        onCheck: () {},
      ),
    );
    for (final meaning in Samples.fruitMeanings) {
      expect(find.text(meaning), findsNothing);
    }
    expect(find.byType(Image), findsNWidgets(4));
    await tester.tap(find.byTooltip('Nghe'));
    await tester.tap(find.text('Nghe chậm'));
    await tester.tap(find.text('오렌지'));
    expect(requests, ['normal', 'slow', 'orange']);
  });

  testWidgets('matching shuffles meanings and returns the connected IDs', (
    tester,
  ) async {
    final meanings = items(Samples.fruitMeanings);
    Map<String, String>? result;
    await show(
      tester,
      MatchPairsRenderer(
        sources: fruit,
        targets: meanings,
        random: Random(3),
        onCheck: (pairs) => result = pairs,
      ),
    );
    final verticalPositions = [
      for (final meaning in meanings)
        tester.getCenter(find.text(meaning.label)).dy,
    ];
    expect(
      verticalPositions,
      isNot(orderedEquals([...verticalPositions]..sort())),
    );
    expect(tester.widget<FilledButton>(check).onPressed, isNull);
    for (var index = 0; index < fruit.length; index++) {
      await tester.tap(find.text(fruit[index].label));
      await tester.pump();
      await tester.tap(find.text(meanings[index].label));
      await tester.pump();
    }
    await tester.tap(check);
    expect(result, {
      for (var index = 0; index < fruit.length; index++)
        fruit[index].id: meanings[index].id,
    });
  });

  for (final translating in [false, true]) {
    testWidgets(
      '${translating ? 'translate' : 'arrange'} shuffles and submits sentence order',
      (tester) async {
        final labels = translating
            ? Samples.translateWords
            : Samples.arrangeWords;
        final words = items(labels);
        List<String>? result;
        await show(
          tester,
          translating
              ? TranslateChooseRenderer(
                  prompt: Samples.translatePrompt,
                  words: words,
                  art: Samples.translateArt,
                  random: Random(5),
                  onCheck: (ids) => result = ids,
                )
              : ArrangeSentenceRenderer(
                  prompt: Samples.arrangePrompt,
                  words: words,
                  art: Samples.arrangeArt,
                  random: Random(5),
                  onCheck: (ids) => result = ids,
                ),
        );
        final tiles = tester.widgetList<ActionChip>(find.byType(ActionChip));
        expect(
          tiles.map((tile) => (tile.label as Text).data),
          isNot(orderedEquals(labels)),
        );
        expect(tester.widget<FilledButton>(check).onPressed, isNull);
        for (final word in words) {
          await tester.tap(find.byKey(ValueKey(word.id)));
          await tester.pump();
        }
        await tester.tap(check);
        expect(result, labels);
      },
    );
  }

  testWidgets('blank and particle differ only in the supplied rule and art', (
    tester,
  ) async {
    final options = items(Samples.particles);
    await show(
      tester,
      FillBlankRenderer(
        sentence: Samples.particleSentence,
        options: options,
        selectedId: null,
        onSelect: (_) {},
        onCheck: () {},
      ),
    );
    expect(find.text(Samples.particleSentence), findsOneWidget);
    expect(find.text(Samples.particleRule), findsNothing);
    await show(
      tester,
      ParticleChoiceRenderer(
        sentence: Samples.particleSentence,
        rule: Samples.particleRule,
        art: Samples.particleArt,
        options: options,
        selectedId: null,
        onSelect: (_) {},
        onCheck: () {},
      ),
    );
    expect(find.text(Samples.particleRule), findsOneWidget);
  });

  testWidgets(
    'conjugation hint explains endings without revealing the answer',
    (tester) async {
      await show(
        tester,
        ConjugateRenderer(
          instruction: Samples.conjugateInstruction,
          sentence: Samples.conjugateSentence,
          hint: Samples.conjugateHint,
          art: Samples.conjugateArt,
          options: items(Samples.conjugations),
          selectedId: null,
          onSelect: (_) {},
          onCheck: () {},
        ),
      );
      expect(find.text(Samples.conjugateHint), findsOneWidget);
      expect(find.textContaining(Samples.conjugations.first), findsOneWidget);
    },
  );

  testWidgets(
    'syllable target is blank until all jamo are dragged into place',
    (tester) async {
      List<String>? result;
      await show(
        tester,
        SyllableBuildRenderer(
          instruction: Samples.jamoInstruction,
          jamo: items(Samples.jamo),
          targetOrder: Samples.jamo,
          composedSyllable: Samples.syllable,
          example: Samples.jamoExample,
          layoutExamples: Samples.jamoLayoutExamples,
          art: Samples.jamoArt,
          onCheck: (ids) => result = ids,
        ),
      );
      final composed = find.descendant(
        of: find.byKey(const ValueKey('syllable-target')),
        matching: find.text(Samples.syllable),
      );
      expect(composed, findsNothing);
      expect(tester.widget<FilledButton>(check).onPressed, isNull);
      for (final (index, jamo) in Samples.jamo.indexed) {
        final start = tester.getCenter(find.byKey(ValueKey('jamo-$jamo')));
        final end = tester.getCenter(find.byKey(ValueKey('jamo-slot-$index')));
        final gesture = await tester.startGesture(start);
        await gesture.moveBy(const Offset(0, -20));
        await tester.pump();
        await gesture.moveTo(end);
        await tester.pump();
        await gesture.up();
        await tester.pumpAndSettle();
        expect(composed, index == 2 ? findsOneWidget : findsNothing);
      }
      await tester.tap(check);
      expect(result, Samples.jamo);
    },
  );

  testWidgets('empty exercise has complete progress and a working course CTA', (
    tester,
  ) async {
    var choseCourse = false;
    await show(
      tester,
      ContentUnavailable(
        progress: const ExerciseProgress(question: 10, total: 10, hearts: 5),
        onChooseCourse: () => choseCourse = true,
      ),
    );
    expect(find.text('Đang cập nhật'), findsOneWidget);
    expect(find.text('Câu 10/10'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      1,
    );
    expect(find.text('Thử lại'), findsNothing);
    await tester.tap(find.text('Học khóa khác'));
    expect(choseCourse, isTrue);
  });
}
