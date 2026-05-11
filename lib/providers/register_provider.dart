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

      final user = response.user;

      if (user != null && user.identities != null && user.identities!.isEmpty) {
        state = AsyncError('User already exists', StackTrace.current);
        return;
      }

      if (user != null) {
        await supabase.from('users').insert({
          'id': user.id,
          'username': name,
          'email': email,
        });

        state = AsyncData(null);
        return;
      }
    } on AuthApiException catch (error) {
      if (error.message.contains('already registered') ||
          error.statusCode == '422') {
        state = AsyncError('User already exists', StackTrace.current);
      } else {
        state = AsyncError(error.message, StackTrace.current);
      }
    } catch (error) {
      state = AsyncError('An unexpected error occurred', StackTrace.current);
    }
  }
}

final registerProvider = NotifierProvider<RegisterNotifier, AsyncValue<void>>(
  RegisterNotifier.new,
);
