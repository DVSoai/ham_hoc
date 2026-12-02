import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';

import '../domain/exercise.dart';
import '../domain/lesson.dart';
import 'lesson_json.dart';

final class AssetLessonRepository implements LessonRepository {
  const AssetLessonRepository(this._bundle);

  final AssetBundle _bundle;

  String _directory(LessonAddress address) =>
      'assets/content/${address.course.code}/${address.level}_u${address.unit}';

  Future<Json> _read(String path) async =>
      object(jsonDecode(await _bundle.loadString(path)));

  @override
  Future<LessonUnit?> unit(LessonAddress address) async {
    final path = '${_directory(address)}/unit.json';
    final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
    if (!manifest.listAssets().contains(path)) return null;
    final json = await _read(path);
    return LessonUnit(
      localized(json['title']) ?? '',
      List.unmodifiable([
        for (final entry in array(json['lessons']).map(object))
          LessonListing(
            entry['order'] as int,
            localized(entry['title']) ?? '',
            entry['status'] as String,
            entry['file'] as String?,
          ),
      ]),
    );
  }

  @override
  Future<Lesson?> load(LessonAddress address) async {
    final listing = await unit(address);
    if (listing == null) return null;
    LessonListing? entry;
    for (final candidate in listing.lessons) {
      if (candidate.order == address.lesson) {
        entry = candidate;
        break;
      }
    }
    if (entry == null || !entry.available) return null;
    final json = await _read('${_directory(address)}/${entry.file}');
    final items = array(json['exercises']).map(object).toList(growable: false);
    final decoder = ExerciseDecoder(
      await _read('assets/content/${address.course.code}/lexicon.json'),
      otherWords: [
        for (final item in items)
          ...array(
            item['options'],
          ).map(object).map((option) => option['text']).whereType<String>(),
      ],
    );
    final exercises = <Exercise>[];
    for (final item in items) {
      final exercise = decoder.decode(item);
      if (exercise is UnsupportedExercise) {
        developer.log(
          'Skipped ${exercise.type} in ${json['id']}:${exercise.metadata.id}',
          name: 'lesson_engine',
        );
      } else {
        exercises.add(exercise);
      }
    }
    if (exercises.isEmpty) return null;
    return Lesson(
      address,
      listing.title,
      localized(json['title']) ?? entry.title,
      json['kind'] as String,
      List.unmodifiable(exercises),
      retryWrong: json['retry_wrong'] as bool? ?? true,
      introduces: strings(json['introduces']),
    );
  }
}
