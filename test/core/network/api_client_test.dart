import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/core/error/failures.dart';
import 'package:ham_hoc/core/network/api_config.dart';
import 'package:ham_hoc/core/network/auth/auth_session_events.dart';
import 'package:ham_hoc/core/network/auth/auth_token_storage.dart';
import 'package:ham_hoc/core/network/auth/auth_tokens.dart';
import 'package:ham_hoc/core/network/dio_failure_mapper.dart';
import 'package:ham_hoc/core/network/interceptors/auth_interceptor.dart';
import 'package:ham_hoc/core/network/network_module.dart';
import 'package:ham_hoc/core/network/safe_api_call.dart';

class _MemoryTokens implements AuthTokenStorage {
  _MemoryTokens([this.tokens]);

  AuthTokens? tokens;
  bool failReads = false;

  @override
  Future<AuthTokens?> read() async {
    if (failReads) throw StateError('keystore unavailable');
    return tokens;
  }

  @override
  Future<void> save(AuthTokens value) async => tokens = value;

  @override
  Future<void> clear() async => tokens = null;
}

typedef _Handler = FutureOr<ResponseBody> Function(RequestOptions options);

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.handler);

  final _Handler handler;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(int status, Object body) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

String _key(String key) => key;

const _old = AuthTokens(accessToken: 'old-access', refreshToken: 'old-refresh');
const _new = AuthTokens(accessToken: 'new-access', refreshToken: 'new-refresh');

void main() {
  late _MemoryTokens storage;
  late AuthSessionEvents events;

  Dio build(_FakeAdapter adapter) => createApiDio(
    storage: storage,
    events: events,
    adapter: adapter,
    options: apiBaseOptions(baseUrl: 'https://api.test'),
    appVersion: () async => '1.2.3',
    log: false,
  );

  setUp(() {
    storage = _MemoryTokens(_old);
    events = AuthSessionEvents();
  });

  test('sends bearer token and app headers', () async {
    final adapter = _FakeAdapter((_) => _json(200, {'ok': true}));
    await build(adapter).get<dynamic>('/v1/me');

    final headers = adapter.requests.single.headers;
    expect(headers['Authorization'], 'Bearer old-access');
    expect(headers['X-App-Version'], '1.2.3');
    expect(headers['Accept-Language'], 'vi');
    expect(headers['X-Platform'], isNotEmpty);
  });

  test('skipAuth requests carry no token', () async {
    final adapter = _FakeAdapter((_) => _json(200, {'ok': true}));
    await build(adapter).post<dynamic>(
      '/v1/auth/guest',
      options: Options(extra: {AuthInterceptor.skipAuth: true}),
    );
    expect(adapter.requests.single.headers['Authorization'], isNull);
  });

  test('401 refreshes once, saves rotated tokens and retries', () async {
    final adapter = _FakeAdapter((options) {
      if (options.path == ApiConfig.refreshPath) {
        expect(options.data, {'refresh_token': 'old-refresh'});
        return _json(200, {
          'access_token': 'new-access',
          'refresh_token': 'new-refresh',
        });
      }
      return options.headers['Authorization'] == 'Bearer new-access'
          ? _json(200, {'xp': 15})
          : _json(401, {
              'error': {'code': 'token_expired'},
            });
    });

    final response = await build(adapter).get<dynamic>('/v1/me');

    expect(response.data, {'xp': 15});
    expect(storage.tokens, _new);
    expect(
      adapter.requests.where((r) => r.path == ApiConfig.refreshPath),
      hasLength(1),
    );
    expect(adapter.requests.last.headers['X-App-Version'], '1.2.3');
  });

  test('parallel 401s share a single refresh', () async {
    final adapter = _FakeAdapter((options) async {
      if (options.path == ApiConfig.refreshPath) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return _json(200, {
          'access_token': 'new-access',
          'refresh_token': 'new-refresh',
        });
      }
      return options.headers['Authorization'] == 'Bearer new-access'
          ? _json(200, {'path': options.path})
          : _json(401, {});
    });
    final dio = build(adapter);

    final results = await Future.wait([
      dio.get<dynamic>('/v1/a'),
      dio.get<dynamic>('/v1/b'),
      dio.get<dynamic>('/v1/c'),
    ]);

    expect(results.map((r) => r.data['path']), ['/v1/a', '/v1/b', '/v1/c']);
    expect(
      adapter.requests.where((r) => r.path == ApiConfig.refreshPath),
      hasLength(1),
    );
  });

  test('rejected refresh clears tokens and reports session expiry', () async {
    final expired = expectLater(events.sessionExpired, emits(anything));
    final adapter = _FakeAdapter(
      (options) => options.path == ApiConfig.refreshPath
          ? _json(401, {
              'error': {'code': 'refresh_revoked'},
            })
          : _json(401, {}),
    );

    final result = await safeApiCall(
      () => build(adapter).get<dynamic>('/v1/me'),
    );

    expect(result.fold((f) => f, (_) => null), isA<UnauthorizedFailure>());
    expect(storage.tokens, isNull);
    await expired;
  });

  test('network error during refresh keeps tokens', () async {
    final adapter = _FakeAdapter((options) {
      if (options.path == ApiConfig.refreshPath) {
        throw DioException.connectionError(
          requestOptions: options,
          reason: 'offline',
        );
      }
      return _json(401, {});
    });

    await expectLater(
      build(adapter).get<dynamic>('/v1/me'),
      throwsA(isA<DioException>()),
    );
    expect(storage.tokens, _old);
  });

  test('a retried request that is still 401 does not refresh again', () async {
    final adapter = _FakeAdapter(
      (options) => options.path == ApiConfig.refreshPath
          ? _json(200, {
              'access_token': 'new-access',
              'refresh_token': 'new-refresh',
            })
          : _json(401, {}),
    );

    await expectLater(
      build(adapter).get<dynamic>('/v1/me'),
      throwsA(isA<DioException>()),
    );
    expect(
      adapter.requests.where((r) => r.path == ApiConfig.refreshPath),
      hasLength(1),
    );
  });

  test('426 reports that the app must be upgraded', () async {
    final upgrade = expectLater(events.upgradeRequired, emits(anything));
    final adapter = _FakeAdapter((_) => _json(426, {}));

    await expectLater(
      build(adapter).get<dynamic>('/v1/me'),
      throwsA(isA<DioException>()),
    );
    await upgrade;
  });

  test('refresh retries once after a 5xx, then succeeds', () async {
    var refreshCalls = 0;
    final adapter = _FakeAdapter((options) {
      if (options.path == ApiConfig.refreshPath) {
        refreshCalls++;
        return refreshCalls == 1
            ? _json(503, {})
            : _json(200, {
                'access_token': 'new-access',
                'refresh_token': 'new-refresh',
              });
      }
      return options.headers['Authorization'] == 'Bearer new-access'
          ? _json(200, {'ok': true})
          : _json(401, {});
    });

    final response = await build(adapter).get<dynamic>('/v1/me');

    expect(response.data, {'ok': true});
    expect(refreshCalls, 2);
    expect(storage.tokens, _new);
  });

  test('malformed refresh body returns the 401 and keeps tokens', () async {
    final adapter = _FakeAdapter(
      (options) => options.path == ApiConfig.refreshPath
          ? _json(200, {'unexpected': true})
          : _json(401, {}),
    );

    await expectLater(
      build(adapter).get<dynamic>('/v1/me').timeout(const Duration(seconds: 2)),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          401,
        ),
      ),
    );
    expect(storage.tokens, _old);
  });

  test('missing refresh_token in the response keeps the old one', () async {
    final adapter = _FakeAdapter((options) {
      if (options.path == ApiConfig.refreshPath) {
        return _json(200, {'access_token': 'new-access'});
      }
      return options.headers['Authorization'] == 'Bearer new-access'
          ? _json(200, {'ok': true})
          : _json(401, {});
    });

    await build(adapter).get<dynamic>('/v1/me');

    expect(
      storage.tokens,
      const AuthTokens(accessToken: 'new-access', refreshToken: 'old-refresh'),
    );
  });

  test('unreadable token storage still sends the request', () async {
    storage.failReads = true;
    final adapter = _FakeAdapter((_) => _json(200, {'ok': true}));

    final response = await build(
      adapter,
    ).get<dynamic>('/v1/me').timeout(const Duration(seconds: 2));

    expect(response.data, {'ok': true});
    expect(adapter.requests.single.headers['Authorization'], isNull);
  });

  group('mapDioException', () {
    final request = RequestOptions(path: '/v1/x');

    Failure map(int status, [Object? body]) => mapDioException(
      DioException.badResponse(
        statusCode: status,
        requestOptions: request,
        response: Response<dynamic>(
          requestOptions: request,
          statusCode: status,
          data: body,
        ),
      ),
      translate: _key,
    );

    test('uses the server message and code when present', () {
      final failure = map(409, {
        'error': {
          'code': 'identity_in_use',
          'message': 'Tài khoản Google đã được dùng',
        },
      });
      expect(failure, isA<ConflictFailure>());
      expect(failure.code, 'identity_in_use');
      expect(failure.message, 'Tài khoản Google đã được dùng');
    });

    test('maps status codes to failures', () {
      expect(map(401), isA<UnauthorizedFailure>());
      expect(map(422), isA<ValidationFailure>());
      expect(map(426), isA<UpgradeRequiredFailure>());
      expect(
        map(503),
        isA<ServerFailure>().having((f) => f.statusCode, 'status', 503),
      );
      expect(map(500, '<html>oops</html>').message, 'network_error_server');
    });

    test('maps connection problems to NetworkFailure', () {
      expect(
        mapDioException(
          DioException.connectionError(requestOptions: request, reason: 'x'),
          translate: _key,
        ),
        isA<NetworkFailure>().having((f) => f.code, 'code', 'offline'),
      );
      expect(
        mapDioException(
          DioException.receiveTimeout(
            timeout: const Duration(seconds: 1),
            requestOptions: request,
          ),
          translate: _key,
        ),
        isA<NetworkFailure>().having((f) => f.code, 'code', 'timeout'),
      );
    });
  });

  test('safeApiCall turns bad JSON into a generic failure', () async {
    final result = await safeApiCall<AuthTokens>(
      () async => AuthTokens.fromJson({'access_token': 1}),
    );
    expect(
      result.fold((f) => f, (_) => null),
      isA<UnexpectedFailure>().having((f) => f.code, 'code', 'bad_response'),
    );
  });
}
