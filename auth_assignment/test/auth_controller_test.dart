import 'package:flutter_test/flutter_test.dart';
import 'package:auth_assignment/controllers/auth_controller.dart';
import 'package:auth_assignment/repositories/demo_auth_repository.dart';

void main() {
  test('demo login and reset flow', () async {
    final auth = AuthController(DemoAuthRepository());
    expect(await auth.login('student@example.com', 'Demo@12345'), isTrue);
    expect(auth.currentUser, isNotNull);
    expect(await auth.forgotPassword('student@example.com'), isTrue);
    expect(await auth.resetPassword('123456', 'Changed123'), isTrue);
    expect(await auth.login('student@example.com', 'Changed123'), isTrue);
    auth.dispose();
  });
  test('invalid input is blocked', () async {
    final auth = AuthController(DemoAuthRepository());
    expect(await auth.login('not-an-email', 'short'), isFalse);
    expect(auth.error, isNotNull);
    auth.dispose();
  });
}
