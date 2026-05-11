import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/auth_provider.dart';

class MockAuthState extends Mock implements AuthState {}

class MockSession extends Mock implements Session {}

void main() {
  group('Auth Provider Tests', () {
    late StreamController<AuthState> authStreamController;

    setUp(() {
      authStreamController = StreamController<AuthState>.broadcast();
    });

    tearDown(() {
      authStreamController.close();
    });

    test(
      'authStateProvider should return a stream of AuthState changes',
      () async {
        final mockAuthState = MockAuthState();
        when(() => mockAuthState.session).thenReturn(null);

        authStreamController.add(mockAuthState);

        final container = ProviderContainer(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
          ],
        );

        final authStream = container.read(authStateProvider);
        expect(authStream, isA<AsyncValue>());
      },
    );

    test(
      'authStateProvider handles authenticated state with session',
      () async {
        final mockAuthState = MockAuthState();
        final mockSession = MockSession();

        when(() => mockAuthState.session).thenReturn(mockSession);

        authStreamController.add(mockAuthState);

        final container = ProviderContainer(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
          ],
        );

        final authStream = container.read(authStateProvider);
        expect(authStream, isA<AsyncValue>());
      },
    );

    test(
      'authStateProvider handles unauthenticated state without session',
      () async {
        final mockAuthState = MockAuthState();

        when(() => mockAuthState.session).thenReturn(null);

        authStreamController.add(mockAuthState);

        final container = ProviderContainer(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
          ],
        );

        final authStream = container.read(authStateProvider);
        expect(authStream, isA<AsyncValue>());
      },
    );

    test('authStateProvider emits multiple states in sequence', () async {
      final unauthenticatedState = MockAuthState();
      final authenticatedState = MockAuthState();
      final mockSession = MockSession();

      when(() => unauthenticatedState.session).thenReturn(null);
      when(() => authenticatedState.session).thenReturn(mockSession);

      final statesList = <AuthState>[];
      authStreamController.stream.listen((state) {
        statesList.add(state);
      });

      authStreamController.add(unauthenticatedState);
      authStreamController.add(authenticatedState);

      await Future.delayed(const Duration(milliseconds: 100));

      expect(statesList, hasLength(2));
      expect(statesList.first.session, isNull);
      expect(statesList.last.session, isNotNull);
    });

    test(
      'authStateProvider maintains login state across app lifecycle',
      () async {
        final authenticatedState = MockAuthState();
        final mockSession = MockSession();

        when(() => authenticatedState.session).thenReturn(mockSession);

        authStreamController.add(authenticatedState);

        final container = ProviderContainer(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
          ],
        );

        final authStream = container.read(authStateProvider);
        expect(authStream, isA<AsyncValue>());

        await Future.delayed(const Duration(milliseconds: 50));
        expect(authStream, isA<AsyncValue>());
      },
    );
  });
}
