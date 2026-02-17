import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.unknown({
    required String message,
    StackTrace? stackTrace,
  }) = _Unknown;
}

String handleException(Object e) {
  log('Exception: $e');
  if (e is DioException) {
    return 'Oops! Something went wrong';
    // return _handleDioException(e);
  } else if (e is PlatformException) {
    return 'Oops! Something went wrong';
    // return e.message ?? 'Something went wrong';
  } else if (e is supabase.AuthException) {
    return e.message;
  } else if (e is supabase.PostgrestException) {
    if (e.code == 'PGRST116') {
      return 'no records found';
    } else if (e.message.contains('Group name already exists')) {
      return 'Group name already exists';
    } else {
      return 'Oops! Something went wrong';
    }
    // return e.message;
  } else if (e is supabase.StorageException) {
    return 'Oops! Something went wrong';
    // return e.message;
  } else {
    return 'Oops! Something went wrong';
    // return e.toString();
  }
}

// String _handleDioException(DioException e) {
//   var errorDescription = '';
//   final dioError = e.type;
//   switch (dioError) {
//     case DioExceptionType.connectionTimeout:
//       errorDescription = 'Connection timeout with API server';
//       break;
//     case DioExceptionType.sendTimeout:
//       errorDescription = 'Send timeout in connection with API server';
//       break;
//     case DioExceptionType.receiveTimeout:
//       errorDescription = 'Receive timeout in connection with API server';
//       break;
//     case DioExceptionType.badResponse:
//       errorDescription =
//           'Received invalid status code: ${e.response!.statusCode}';
//       break;
//     case DioExceptionType.cancel:
//       errorDescription = 'Request to API server was cancelled';
//       break;
//     case DioExceptionType.unknown:
//       errorDescription = e.message ?? 'Something went wrong';
//       break;
//     case DioExceptionType.badCertificate:
//       errorDescription = 'Bad certificate';
//       break;
//     case DioExceptionType.connectionError:
//       errorDescription = 'Connection error';
//       break;
//   }
//   return errorDescription;
// }
