import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Initializes services required by both the main UI and background isolates.
Future<void> initializeSharedServices() async {
  // 1. Load environment variables from .env file.
  // Ensures both isolates have access to secrets and config.
  if (kDebugMode) {
    await dotenv.load(fileName: '.env.development');
  } else {
    await dotenv.load(fileName: '.env');
  }

  // 2. Configure dependency injection for the current isolate.
  // This sets up a dedicated 'get_it' instance for this isolate.
  configureDependencies();

  // 3. Initialize the Supabase client for the current isolate.
  // It's safe to call this in each isolate.
  await Supabase.initialize(
    url: dotenv.get('SUPABASE_URL'),
    anonKey: dotenv.get('SUPABASE_ANON_KEY'),
  );
}
