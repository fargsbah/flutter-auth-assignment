class Validators {
  Validators._();
  static String? name(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'الاسم مطلوب';
    if (text.length < 3) return 'الاسم يجب أن يكون 3 أحرف على الأقل';
    if (text.length > 80) return 'الاسم طويل جدًا';
    return null;
  }

  static String? email(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'البريد الإلكتروني مطلوب';
    if (text.length > 254 || !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text)) {
      return 'أدخل بريدًا إلكترونيًا صحيحًا';
    }
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'كلمة المرور مطلوبة';
    if (text.length < 8) return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    if (text.length > 128) return 'كلمة المرور طويلة جدًا';
    if (!RegExp(r'[A-Za-z]').hasMatch(text) || !RegExp(r'[0-9]').hasMatch(text)) {
      return 'استخدم حرفًا ورقمًا على الأقل';
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value != original) return 'كلمتا المرور غير متطابقتين';
    return password(value);
  }

  static String? resetCode(String? value) {
    if (!RegExp(r'^\d{6}$').hasMatch((value ?? '').trim())) return 'أدخل رمزًا مكونًا من 6 أرقام';
    return null;
  }
}
