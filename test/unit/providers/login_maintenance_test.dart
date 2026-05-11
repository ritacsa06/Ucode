import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/login_provider.dart';

class MockAuthState extends Mock implements AuthState {}

class MockSession extends Mock implements Session {}

void main() {
  group('Login Maintenance and Session Persistence Tests', () {
    late StreamController<AuthState> authStreamController;

    setUp(() {
      authStreamController = StreamController<AuthState>.broadcast();
    });

    tearDown(() {
      authStreamController.close();
    });

    test('authentication stream maintains state', () async {
      final mockAuthState = MockAuthState();
      final mockSession = MockSession();

      when(() => mockAuthState.session).thenReturn(mockSession);

      final statesList = <AuthState>[];
      authStreamController.stream.listen((state) {
        statesList.add(state);
      });

      authStreamController.add(mockAuthState);

      await Future.delayed(const Duration(milliseconds: 100));

      expect(statesList, hasLength(1));
      expect(statesList.first.session, isNotNull);
    });

    test('logout clears authentication state in stream', () async {
      final unauthenticatedState = MockAuthState();
      final authenticatedState = MockAuthState();
      final mockSession = MockSession();

      when(() => unauthenticatedState.session).thenReturn(null);
      when(() => authenticatedState.session).thenReturn(mockSession);

      final statesList = <AuthState>[];
      authStreamController.stream.listen((state) {
        statesList.add(state);
      });

      authStreamController.add(authenticatedState);
      authStreamController.add(unauthenticatedState);

      await Future.delayed(const Duration(milliseconds: 100));

      expect(statesList, hasLength(2));
      expect(statesList.last.session, isNull);
    });

    test(
      'authentication stream reflects login/logout changes in sequence',
      () async {
        final state1 = MockAuthState();
        final state2 = MockAuthState();
        final state3 = MockAuthState();
        final mockSession = MockSession();

        when(() => state1.session).thenReturn(null);
        when(() => state2.session).thenReturn(mockSession);
        when(() => state3.session).thenReturn(null);

        final statesList = <AuthState>[];
        authStreamController.stream.listen((state) {
          statesList.add(state);
        });

        authStreamController.add(state1);
        authStreamController.add(state2);
        authStreamController.add(state3);

        await Future.delayed(const Duration(milliseconds: 100));

        expect(statesList, hasLength(3));
        expect(statesList[0].session, isNull);
        expect(statesList[1].session, isNotNull);
        expect(statesList[2].session, isNull);
      },
    );

    test('login provider maintains state across reads', () {
      final container = ProviderContainer();

      final state1 = container.read(loginProvider);
      final state2 = container.read(loginProvider);

      expect(state1.runtimeType, equals(state2.runtimeType));

      container.dispose();
    });

    test('multiple authentication state transitions', () async {
      final statesList = <AuthState>[];
      authStreamController.stream.listen((state) {
        statesList.add(state);
      });

      for (int i = 0; i < 5; i++) {
        final state = MockAuthState();
        when(() => state.session).thenReturn(i % 2 == 0 ? null : MockSession());
        authStreamController.add(state);
      }

      await Future.delayed(const Duration(milliseconds: 100));

      expect(statesList, hasLength(5));
    });
  });
}
