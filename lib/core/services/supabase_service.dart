import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service responsible for managing Supabase initialization
class SupabaseService {
  SupabaseService._internal();

  static SupabaseService? _instance;

  static SupabaseService get instance =>
      _instance ??= SupabaseService._internal();

  /// Initialize Supabase service using environment variables
  Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: dotenv.env['SUPABASE_URL']!,
        anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
        debug: kDebugMode,
      );
    } on Exception catch (e, stackTrace) {
      log('SupabaseService: Failed to initialize Supabase: $e');
      log('SupabaseService: Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Get the current Supabase client instance
  SupabaseClient get client => Supabase.instance.client;

  /// Check if Supabase is initialized
  bool get isInitialized {
    try {
      // Access client to verify initialization - throws if not initialized
      final _ = Supabase.instance.client;
      return true;
    } on Exception {
      return false;
    }
  }
}
