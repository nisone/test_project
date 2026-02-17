import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:supabase_flutter/supabase_flutter.dart';

part 'failure.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const factory Failure.unknown({
    required String message,
    StackTrace? stackTrace,
  }) = _Unknown;
}

String handleException(Object e) {
  log('Exception: $e');
  if (e is DioException) {
    return 'Oops! Something went wrong';
  } else if (e is PlatformException) {
    return 'Oops! Something went wrong';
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
  } else if (e is StorageException) {
    return 'Oops! Something went wrong';
  } else {
    return 'Oops! Something went wrong';
  }
}
