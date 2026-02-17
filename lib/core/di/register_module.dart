import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/router/router.dart';
import 'package:naija_impact/core/services/supabase_service.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_persistence/stream_chat_persistence.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  SupabaseClient get supabase => SupabaseService.instance.client;

  @lazySingleton
  AppRouter get appRouter => AppRouter();

  @lazySingleton
  StreamChatClient get streamChatClient {
    final persistenceClient = StreamChatPersistenceClient(
      connectionMode: ConnectionMode.background,
    );

    return StreamChatClient(
      dotenv.env['STREAM_KEY'] ?? '', //
    )..chatPersistenceClient = persistenceClient;
  }
}
