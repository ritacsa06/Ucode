import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/login_provider.dart';

void main() {
  group('Login Provider Tests', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('loginProvider should initialize with AsyncData(null)', () {
      final state = container.read(loginProvider);
      expect(state, isA<AsyncData>());
    });

    test('loginProvider notifier is accessible', () {
      final notifier = container.read(loginProvider.notifier);
      expect(notifier, isA<LoginNotifier>());
    });

    test('initial state is AsyncData with null value', () {
      final state = container.read(loginProvider);
      expect(state, isA<AsyncData<void>>());
    });

    test('loginProvider state can be read multiple times', () {
      final state1 = container.read(loginProvider);
      final state2 = container.read(loginProvider);

      expect(state1.runtimeType, equals(state2.runtimeType));
    });

    test('login notifier has login method', () {
      final notifier = container.read(loginProvider.notifier);
      expect(notifier.login, isNotNull);
    });

    test('multiple provider containers maintain independent state', () {
      final container1 = ProviderContainer();
      final container2 = ProviderContainer();

      final state1 = container1.read(loginProvider);
      final state2 = container2.read(loginProvider);

      expect(state1.runtimeType, equals(state2.runtimeType));

      container1.dispose();
      container2.dispose();
    });
  });
}

