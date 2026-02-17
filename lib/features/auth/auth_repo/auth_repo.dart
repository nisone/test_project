import 'dart:collection';
import 'dart:convert';
import 'dart:developer';
import 'package:crypto/crypto.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/failure/failure.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRepo {
  TaskEither<Failure, Map<String, dynamic>?> signInWithGoogle();
  TaskEither<Failure, Session?> signInWithEmail(HashMap<String, dynamic> data);
  TaskEither<Failure, User?> signUpWithEmail(HashMap<String, dynamic> data);
  TaskEither<Failure, Unit> signOut();
  TaskEither<Failure, Session?> verifyOtp(HashMap<String, dynamic> data);
  TaskEither<Failure, String?> resendEmailVerification(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> passwordRecovery(String email);
  TaskEither<Failure, Map<String, dynamic>?> signInWithApple();
  TaskEither<Failure, Unit> updatePassword(String newPassword);
  TaskEither<Failure, Unit> saveUserData(HashMap<String, dynamic> data);
  TaskEither<Failure, Unit> updateProfilePicture(String imageUrl);
  TaskEither<Failure, bool> checkUsernameAvailability(String username);
  TaskEither<Failure, Unit> deleteAccount();
}

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(SupabaseClient client) : _client = client;
  final SupabaseClient _client;
  @override
  TaskEither<Failure, Unit> passwordRecovery(String email) {
    return TaskEither.tryCatch(
      () {
        return _client.auth.resetPasswordForEmail(email).then((value) => unit);
      },
      (e, s) {
        log('Password recovery error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, String?> resendEmailVerification(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () => _client.auth
          .resend(
            email: data['email'] as String,
            type: data['is_recover'] == true
                ? OtpType.recovery
                : OtpType.signup,
          )
          .then((value) => value.messageId),
      (e, s) {
        log('Resend email verification error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Session?> signInWithEmail(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () => _client.auth
          .signInWithPassword(
            email: data['email'] as String,
            password: data['password'] as String,
          )
          .then((value) => value.session),
      (e, s) {
        log('Signin with email error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Map<String, dynamic>?> signInWithGoogle() {
    return TaskEither.tryCatch(
      () async {
        const webClientId =
            '154483031845-epk0rp429hkqubnf013j6sqhi09024bp.apps.googleusercontent.com';
        const iosClientId =
            '154483031845-8vj2cv3i0l0jtaisj7cq7i0k04u3ihss.apps.googleusercontent.com';

        await GoogleSignIn.instance.initialize(
          clientId: iosClientId,
          serverClientId: webClientId,
        );
        final googleUser = await GoogleSignIn.instance.authenticate(
          scopeHint: ['email', 'profile'],
        );

        final googleAuth = googleUser.authentication;
        final idToken = googleAuth.idToken;

        if (idToken == null) {
          throw Exception('No ID Token found.');
        }

        await _client.auth.signInWithIdToken(
          provider: OAuthProvider.google,
          idToken: idToken,
        );

        final currentUser = _client.auth.currentUser;
        if (currentUser == null) {
          throw Exception(
            'Authentication failed: No user session after Google sign-in',
          );
        }

        final userExist = await _client
            .from(DatabaseConstants.usersTable)
            .select()
            .eq('id', currentUser.id)
            .count()
            .then((value) => value.count);

        return {
          'fullname': googleUser.displayName,
          'email': googleUser.email,
          'id': currentUser.id,
          'is_new_user': userExist == 0,
        };
      },
      (error, stackTrace) {
        log('GOOGLE_SIGNIN_ERROR', error: error, stackTrace: stackTrace);
        return Failure.unknown(
          message: handleException(error),
          stackTrace: stackTrace,
        );
      },
    );
  }

  @override
  TaskEither<Failure, Unit> signOut() {
    return TaskEither.tryCatch(
      () => _client.auth.signOut().then((value) => unit),
      (e, s) {
        log('Sign out error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, User?> signUpWithEmail(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () => _client.auth
          .signUp(
            email: data['email'] as String,
            password: data['password'] as String,
            data: {
              'email': data['email'],
            },
          )
          .then((value) => value.user),
      (e, s) {
        log('Sign up with email error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Session?> verifyOtp(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () => _client.auth
          .verifyOTP(
            email: data['email'] as String,
            token: data['otp'] as String,
            type: OtpType.email,
            // type: data['isPasswordRecovery'] as bool
            //     ? OtpType.recovery
            //     : OtpType.signup,
          )
          .then((value) => value.session),
      (e, s) {
        log('Verify otp error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Map<String, dynamic>?> signInWithApple() {
    return TaskEither.tryCatch(
      () async {
        final rawNonce = _client.auth.generateRawNonce();
        final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();
        final credential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
          webAuthenticationOptions: WebAuthenticationOptions(
            clientId: 'com.naijaimpact.app.web',
            redirectUri:
                // while for Android you will be using the API server that redirects back into your app via a deep link
                // NOTE(tp): For package local development use (as described in `Development.md`)
                // Uri.parse('https://siwa-flutter-plugin.dev/')
                Uri.parse(
                  'https://unbuxjchnvhmjlcecgll.supabase.co/auth/v1/callback',
                ),
          ),
          nonce: hashedNonce,
        );

        final idToken = credential.identityToken;
        if (idToken == null) {
          throw const AuthException(
            'Could not find ID Token from generated credential.',
          );
        }

        // final rawNonce =
        //     credential.authorizationCode; // or generate your own nonce
        final res = await _client.auth.signInWithIdToken(
          provider: OAuthProvider.apple,
          idToken: idToken,
          nonce: rawNonce,
          accessToken: credential.authorizationCode,
        );

        // Prefer values returned from Apple on first consent; fallback to Supabase user data
        final String resolvedEmail =
            credential.email ??
            res.user?.email ??
            _client.auth.currentUser?.email ??
            '';
        final String credentialFullName =
            [
                  credential.givenName,
                  credential.familyName,
                ]
                .whereType<String>()
                .where((s) => s.trim().isNotEmpty)
                .join(' ')
                .trim();
        final String metaFullName =
            (res.user?.userMetadata?['fullname'] as String?) ??
            (res.user?.userMetadata?['name'] as String?) ??
            '';
        final String resolvedFullName = credentialFullName.isNotEmpty
            ? credentialFullName
            : metaFullName;

        // If we have a full name from Apple but metadata is empty, persist it to auth metadata
        if (resolvedFullName.isNotEmpty && metaFullName.isEmpty) {
          await _client.auth.updateUser(
            UserAttributes(
              data: {
                'fullname': resolvedFullName,
              },
            ),
          );
        }

        // Get current user after Apple sign-in
        final currentUser = _client.auth.currentUser;
        if (currentUser == null) {
          throw Exception(
            'Authentication failed: No user session after Apple sign-in',
          );
        }

        final userExist = await _client
            .from(DatabaseConstants.usersTable)
            .select('*')
            .eq('id', currentUser.id)
            .count()
            .then((value) => value.count);

        return {
          'fullname': resolvedFullName.isNotEmpty ? resolvedFullName : null,
          'email': resolvedEmail.isNotEmpty ? resolvedEmail : null,
          'id': currentUser.id,
          'is_new_user': userExist == 0,
        };
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> updatePassword(String newPassword) {
    return TaskEither.tryCatch(
      () async {
        await _client.auth.updateUser(
          UserAttributes(
            password: newPassword,
          ),
        );
        return unit;
      },
      (e, s) {
        log('Update password error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Unit> saveUserData(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () async {
        final user = _client.auth.currentUser;
        if (user == null) {
          throw Exception('No authenticated user found.');
        }
        await _client.from('users').insert({
          'id': user.id,
          'email': data['email'] as String,
          'fullname': data['fullname'] as String,
          'profession': data['profession'] as String,
          'username': data['username'] as String,
        });

        return unit;
      },
      (e, s) {
        log('Save user data error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Unit> updateProfilePicture(String imageUrl) {
    return TaskEither.tryCatch(
      () async {
        final user = _client.auth.currentUser;
        if (user == null) {
          throw Exception('No authenticated user found.');
        }
        await _client
            .from('users')
            .update({
              'profile_image_url': imageUrl,
            })
            .eq('id', user.id);

        return unit;
      },
      (e, s) {
        log('Update profile picture error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, bool> checkUsernameAvailability(String username) {
    return TaskEither.tryCatch(
      () async {
        // Case-insensitive check using ilike
        final response = await _client
            .from('users')
            .select('username')
            .ilike('username', username)
            .maybeSingle();

        // Returns true if username is available (no match found)
        return response == null;
      },
      (e, s) {
        log('Check username availability error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }

  @override
  TaskEither<Failure, Unit> deleteAccount() {
    return TaskEither.tryCatch(
      () async {
        final session = _client.auth.currentSession;

        if (session == null) {
          throw Exception('No active session found.');
        }

        // Call Edge Function to delete user data and auth user
        final response = await _client.functions.invoke(
          'delete-user',
          headers: {
            'Authorization': 'Bearer ${session.accessToken}',
          },
        );

        if (response.status != 200) {
          throw Exception('Failed to delete account');
        }

        await _client.auth.signOut();

        return unit;
      },
      (e, s) {
        log('Delete account error $e', name: 'Auth repo');
        return Failure.unknown(message: handleException(e), stackTrace: s);
      },
    );
  }
}
