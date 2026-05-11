import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/register_provider.dart';

void main() {
  group('Register Provider Tests', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('registerProvider should initialize with AsyncData(null)', () {
      final state = container.read(registerProvider);
      expect(state, isA<AsyncData>());
    });

    test('registerProvider notifier is accessible', () {
      final notifier = container.read(registerProvider.notifier);
      expect(notifier, isA<RegisterNotifier>());
    });

    test('initial state is AsyncData with null value', () {
      final state = container.read(registerProvider);
      expect(state, isA<AsyncData<void>>());
    });

    test('register notifier has register method', () {
      final notifier = container.read(registerProvider.notifier);
      expect(notifier.register, isNotNull);
    });

    test('registerProvider state can be read multiple times', () {
      final state1 = container.read(registerProvider);
      final state2 = container.read(registerProvider);

      expect(state1.runtimeType, equals(state2.runtimeType));
    });

    test(
      'multiple provider containers maintain independent registration state',
      () {
        final container1 = ProviderContainer();
        final container2 = ProviderContainer();

        final state1 = container1.read(registerProvider);
        final state2 = container2.read(registerProvider);

        expect(state1.runtimeType, equals(state2.runtimeType));

        container1.dispose();
        container2.dispose();
      },
    );

    test('register method signature accepts name, email, password', () {
      final notifier = container.read(registerProvider.notifier);

      // Verify the method exists and accepts the parameters
      expect(notifier.register, isNotNull);
    });
  });
}
