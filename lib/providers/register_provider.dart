import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> register(String name, String email, String password) async {
    state = const AsyncLoading();

    final supabase = Supabase.instance.client;

    try {
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final userId = response.user?.id;

        await supabase.from('users').insert({'id': userId, 'username': name});

        state = const AsyncData(null);
      } else {
        state = AsyncError('Error creating the account', StackTrace.current);
      }
    } on AuthApiException catch (error) {
      state = AsyncError(error, StackTrace.current);
    } catch (error) {
      state = AsyncError(error, StackTrace.current);
    }
  }
}

final registerProvider = NotifierProvider<RegisterNotifier, AsyncValue<void>>(
  RegisterNotifier.new,
);
