import 'package:flutter/foundation.dart';
import '../models/auth_user.dart';
import '../repositories/auth_repository.dart';
import '../repositories/demo_auth_repository.dart';
import '../utils/validators.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _repo;
  AuthController(this._repo);

  bool isLoading = false;
  String? error;
  String? message;
  AuthUser? currentUser;
  String? pendingResetEmail;

  Future<bool> _perform(Future<void> Function() action) async {
    if (isLoading) return false;
    isLoading = true;
    error = null;
    message = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthException catch (e) {
      error = e.message;
      return false;
    } catch (_) {
      error = 'حدث خطأ غير متوقع. حاول مجددًا';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) => _perform(() async {
    _validate(Validators.email(email));
    _validate(Validators.password(password));
    currentUser = await _repo.login(email.trim(), password);
    message = 'أهلًا بك، ${currentUser!.name}';
  });

  Future<bool> register(String name, String email, String password) => _perform(() async {
    _validate(Validators.name(name));
    _validate(Validators.email(email));
    _validate(Validators.password(password));
    currentUser = await _repo.register(name.trim(), email.trim(), password);
    message = 'تم إنشاء الحساب بنجاح';
  });

  Future<bool> forgotPassword(String email) => _perform(() async {
    _validate(Validators.email(email));
    await _repo.requestPasswordReset(email.trim());
    pendingResetEmail = email.trim();
    message = 'إذا كان الحساب موجودًا، فقد تم طلب رمز الاستعادة';
  });

  Future<bool> resetPassword(String code, String password) => _perform(() async {
    final email = pendingResetEmail;
    if (email == null) throw const AuthException('ابدأ من شاشة استعادة كلمة المرور');
    _validate(Validators.resetCode(code));
    _validate(Validators.password(password));
    await _repo.resetPassword(email, code.trim(), password);
    pendingResetEmail = null;
    message = 'تم تغيير كلمة المرور بنجاح';
  });

  void logout() {
    currentUser = null;
    error = null;
    message = null;
    notifyListeners();
  }

  void _validate(String? issue) {
    if (issue != null) throw AuthException(issue);
  }
}
