import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      state = const AsyncData(null);
    } on AuthException catch (e) {
      final message = switch (e.statusCode) {
        '400' => 'Incorrect password. Please try again.',
        '422' => 'Invalid email format.',
        _ => switch (e.message.toLowerCase()) {
            String m when m.contains('invalid login credentials') =>
              'Incorrect password. Please try again.',
            String m when m.contains('user not found') =>
              'No account found with that email.',
            String m when m.contains('email not confirmed') =>
              'Please verify your email address before logging in.',
            String m when m.contains('too many requests') =>
              'Too many attempts. Please wait a moment and try again.',
            _ => 'Login failed. Please try again.',
          },
      };

      state = AsyncError(message, StackTrace.current);
    } catch (_) {
      state = AsyncError(
        'An unexpected error occurred. Please try again.',
        StackTrace.current,
      );
    }
  }
}

final loginProvider = NotifierProvider<LoginNotifier, AsyncValue<void>>(
  LoginNotifier.new,
);
