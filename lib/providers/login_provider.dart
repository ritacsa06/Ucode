import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      state = const AsyncData(null);
    } on AuthException catch (e) {
      final msg = e.message.toLowerCase().contains('too many requests')
          ? 'Too many attempts. Please wait a moment.'
          : 'Invalid login credentials. Please try again.';
      state = AsyncError(msg, StackTrace.current);
    } catch (_) {
      state = AsyncError('An unexpected error occurred.', StackTrace.current);
    }
  }
}

final loginProvider = NotifierProvider<LoginNotifier, AsyncValue<void>>(
  LoginNotifier.new,
);
