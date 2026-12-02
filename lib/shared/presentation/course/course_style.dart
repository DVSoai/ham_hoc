import 'package:flutter/material.dart';

import '../../domain/entities/course.dart';

extension CourseStyle on Course {
  Color get color => Color(config.accent);

  String get bannerAsset => switch (this) {
    Course.korean => 'korea',
    Course.english => 'england',
    Course.chinese => 'china',
  };

  Alignment get bannerAlignment => switch (this) {
    Course.korean => Alignment.topCenter,
    Course.english || Course.chinese => Alignment.center,
  };

  String get label => switch (this) {
    Course.korean => 'Tiếng Hàn',
    Course.english => 'Tiếng Anh',
    Course.chinese => 'Tiếng Trung',
  };

  String get flag => switch (this) {
    Course.korean => 'kr',
    Course.english => 'gb',
    Course.chinese => 'cn',
  };

  String get englishLabel => switch (this) {
    Course.korean => 'Korean',
    Course.english => 'English',
    Course.chinese => 'Chinese',
  };
}
