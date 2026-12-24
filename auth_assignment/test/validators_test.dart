import 'package:flutter_test/flutter_test.dart';
import 'package:auth_assignment/utils/validators.dart';

void main() {
  test('email validation', () {
    expect(Validators.email('bad'), isNotNull);
    expect(Validators.email('student@example.com'), isNull);
  });
  test('password validation', () {
    expect(Validators.password('short'), isNotNull);
    expect(Validators.password('GoodPass123'), isNull);
  });
  test('matching passwords', () {
    expect(Validators.confirmPassword('GoodPass123', 'GoodPass123'), isNull);
    expect(Validators.confirmPassword('GoodPass124', 'GoodPass123'), isNotNull);
  });
}
