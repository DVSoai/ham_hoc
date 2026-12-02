import 'dart:developer' as developer;

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../error/failures.dart';
import 'dio_failure_mapper.dart';

/// Bọc một lời gọi API (thường là hàm của Retrofit client) cho repository:
///
/// ```dart
/// Future<Either<Failure, LessonDto>> getLesson(String code) =>
///     safeApiCall(() => _api.getLesson(code));
/// ```
///
/// Lỗi parse JSON (thiếu trường, sai kiểu) chỉ ghi log, không đưa chi tiết
/// cho người dùng: `ApiCallerMixin` sẽ hiện câu lỗi chung.
Future<Either<Failure, T>> safeApiCall<T>(Future<T> Function() request) async {
  try {
    return Right(await request());
  } on DioException catch (error) {
    return Left(mapDioException(error));
  } on FormatException catch (error, stackTrace) {
    return Left(_badResponse(error, stackTrace));
  } on TypeError catch (error, stackTrace) {
    return Left(_badResponse(error, stackTrace));
  }
}

Failure _badResponse(Object error, StackTrace stackTrace) {
  developer.log(
    'Response does not match the model',
    name: 'safeApiCall',
    error: error,
    stackTrace: stackTrace,
  );
  return const UnexpectedFailure(code: 'bad_response');
}
