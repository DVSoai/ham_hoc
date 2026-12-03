import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/auth_repository.dart';

final class FakeAuthDatasource {
  FakeAuthDatasource(this.preferences, {this.googleAccountExists = true});

  final SharedPreferences preferences;
  final bool googleAccountExists;
  static const sampleEmail = 'lan@example.com';
  static const samplePassword = 'HamHoc123';
  static const sampleCode = '123456';
  static const _sessionKey = 'fake_auth_session';
  static const _progressKey = 'fake_auth_progress';
  static const _promptKey = 'fake_auth_prompt_seen';

  final accounts = <String, String>{sampleEmail: samplePassword};
  DateTime? codeExpires;
  AuthCredentials? pendingUpgrade;
  String? pendingReset;

  String? get session => preferences.getString(_sessionKey);
  Future<void> setSession(String? email) async {
    if (email == null) {
      await preferences.remove(_sessionKey);
    } else {
      await preferences.setString(_sessionKey, email);
    }
  }

  Map<String, int> get lessons {
    final stored = preferences.getString(_progressKey);
    return stored == null
        ? {}
        : Map<String, int>.from(jsonDecode(stored) as Map);
  }

  Future<void> saveLessons(Map<String, int> lessons) async {
    await preferences.setString(_progressKey, jsonEncode(lessons));
  }

  bool get promptSeen => preferences.getBool(_promptKey) ?? false;

  Future<void> markPromptSeen() async {
    await preferences.setBool(_promptKey, true);
  }
}
