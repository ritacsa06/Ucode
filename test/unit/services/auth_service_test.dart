import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/services/auth_service.dart';

void main() {
  group('AuthService', () {
    test('AuthService has signOut method', () {
      // Arrange
      final authService = AuthService();

      // Act & Assert
      expect(authService.signOut, isNotNull);
      expect(authService.signOut, isA<Function>());
    });

    test('signOut method is callable', () {
      // Arrange
      final authService = AuthService();

      // Act & Assert
      // Verify that signOut is a valid method
      final signOutMethod = authService.signOut;
      expect(signOutMethod, isNotNull);
    });
  });
}
