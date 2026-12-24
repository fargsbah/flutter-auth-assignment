import '../models/auth_user.dart';
import 'auth_repository.dart';

/// Demo-only in-memory repository. Never store plaintext passwords in production.
class DemoAuthRepository implements AuthRepository {
  final Map<String, _DemoAccount> _accounts = {
    'student@example.com': _DemoAccount('طالب تجريبي', 'Demo@12345'),
  };
  final Map<String, String> _resetCodes = {};

  Future<void> _simulateNetwork() => Future<void>.delayed(const Duration(milliseconds: 450));

  @override
  Future<AuthUser> login(String email, String password) async {
    await _simulateNetwork();
    final account = _accounts[email.toLowerCase()];
    if (account == null || account.password != password) {
      throw const AuthException('البريد الإلكتروني أو كلمة المرور غير صحيحة');
    }
    return AuthUser(name: account.name, email: email.toLowerCase());
  }

  @override
  Future<AuthUser> register(String name, String email, String password) async {
    await _simulateNetwork();
    final key = email.toLowerCase();
    if (_accounts.containsKey(key)) {
      throw const AuthException('البريد الإلكتروني مسجل بالفعل');
    }
    _accounts[key] = _DemoAccount(name, password);
    return AuthUser(name: name, email: key);
  }

  @override
  Future<void> requestPasswordReset(String email) async {
    await _simulateNetwork();
    final key = email.toLowerCase();
    // Demo: do not disclose account existence. The code is never sent by email.
    if (_accounts.containsKey(key)) _resetCodes[key] = '123456';
  }

  @override
  Future<void> resetPassword(String email, String code, String newPassword) async {
    await _simulateNetwork();
    final key = email.toLowerCase();
    if (_resetCodes[key] != code || !_accounts.containsKey(key)) {
      throw const AuthException('الرمز غير صحيح أو انتهت صلاحيته');
    }
    _accounts[key]!.password = newPassword;
    _resetCodes.remove(key);
  }
}

class _DemoAccount {
  final String name;
  String password;
  _DemoAccount(this.name, this.password);
}

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);
}
