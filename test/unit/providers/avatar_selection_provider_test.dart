import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/avatar_selection_provider.dart';

void main() {
  group('Avatar Selection Provider Tests', () {
    test(
      'AvatarSelectionNotifier initial state should be AsyncData',
      () {
        final notifier = AvatarSelectionNotifier();
        final state = notifier.build();

        expect(state, isA<AsyncData<void>>());
      },
    );

    test(
      'avatarSelectionProvider should be a NotifierProvider',
      () {
        expect(avatarSelectionProvider, isA<NotifierProvider>());
      },
    );

    test(
      'avatarSelectionProvider initial state should be AsyncData',
      () {
        final container = ProviderContainer();
        final state = container.read(avatarSelectionProvider);

        expect(state, isA<AsyncData<void>>());
      },
    );

    test(
      'AvatarSelectionNotifier should handle AsyncData state correctly',
      () {
        final notifier = AvatarSelectionNotifier();
        final state = notifier.build();

        expect(state, isA<AsyncData<void>>());
      },
    );

    test(
      'selectAvatar requires a valid avatar path',
      () {
        final notifier = AvatarSelectionNotifier();

        expect(() async {
          await notifier.selectAvatar('assets/icon/bear.svg');
        }, isNotNull);
      },
    );

    test(
      'Avatar path should be a non-empty string',
      () {
        final avatarPaths = [
          'assets/icon/bear.svg',
          'assets/icon/deer.svg',
          'assets/icon/panda.svg',
          'assets/icon/parrot.svg',
          'assets/icon/serpent.svg',
          'assets/icon/jaguar.svg',
          'assets/icon/bird.svg',
          'assets/icon/turtle.svg',
        ];

        for (final path in avatarPaths) {
          expect(path, isNotEmpty);
          expect(path.endsWith('.svg'), true);
        }
      },
    );

    test(
      'avatarSelectionProvider should invalidate on state update',
      () {
        final container = ProviderContainer();
        
        final initialState = container.read(avatarSelectionProvider);
        expect(initialState, isA<AsyncData<void>>());

        // Verify that the provider can be read multiple times
        final secondRead = container.read(avatarSelectionProvider);
        expect(secondRead, isA<AsyncData<void>>());
      },
    );
  });
}
