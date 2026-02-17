import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'auth_check_event.dart';
part 'auth_check_state.dart';
part 'auth_check_bloc.freezed.dart';

@injectable
class AuthCheckBloc extends Bloc<AuthCheckEvent, AuthCheckState> {
  AuthCheckBloc(this._client) : super(const AuthCheckState.initial()) {
    on<_CheckAuth>((event, emit) {
      final session = _client.auth.currentSession;
      if (session != null) {
        sessionNotifier.value = session;
        emit(AuthCheckState.authenticated(session));
      } else {
        emit(const AuthCheckState.unauthenticated());
      }
      debugPrint('session: $session');
    });
    on<_SignedOut>((event, emit) {
      // emit(AuthCheckState.initial());
      _client.auth.signOut();
      // sessionNotifier.value = null;
      // emit(AuthCheckState.unauthenticated());
    });
  }
  final SupabaseClient _client;
}
