import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../utils/validators.dart';
import '../widgets/auth_shell.dart';

class LoginPage extends StatefulWidget {
  final AuthController auth;
  const LoginPage({super.key, required this.auth});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  @override
  void dispose() { email.dispose(); password.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'مرحبًا بعودتك', subtitle: 'سجّل دخولك للوصول إلى حسابك', icon: Icons.lock_open_rounded,
    child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AuthField(controller: email, label: 'البريد الإلكتروني', icon: Icons.email_outlined,
        validator: Validators.email, keyboardType: TextInputType.emailAddress),
      AuthField(controller: password, label: 'كلمة المرور', icon: Icons.lock_outline,
        validator: Validators.password, secret: true),
      Align(alignment: Alignment.centerLeft, child: TextButton(
        onPressed: () => Navigator.pushNamed(context, '/forgot'), child: const Text('نسيت كلمة المرور؟'))),
      const SizedBox(height: 10),
      ListenableBuilder(listenable: widget.auth, builder: (context, _) => SubmitButton(
        text: 'تسجيل الدخول', loading: widget.auth.isLoading, onPressed: () async {
          if (!form.currentState!.validate()) return;
          final ok = await widget.auth.login(email.text, password.text);
          if (!context.mounted) return;
          showAuthFeedback(context, widget.auth.message, widget.auth.error);
          if (ok) Navigator.pushReplacementNamed(context, '/home');
        })),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('ليس لديك حساب؟'),
        TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: const Text('إنشاء حساب')),
      ]),
      const SizedBox(height: 12),
      const Text('للتجربة: student@example.com / Demo@12345', textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
    ])),
  );
}

class RegisterPage extends StatefulWidget {
  final AuthController auth;
  const RegisterPage({super.key, required this.auth});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}
class _RegisterPageState extends State<RegisterPage> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  @override
  void dispose() { name.dispose(); email.dispose(); password.dispose(); confirm.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'إنشاء حساب جديد', subtitle: 'أدخل بياناتك لبدء الاستخدام', icon: Icons.person_add_alt_1_rounded,
    child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AuthField(controller: name, label: 'الاسم الكامل', icon: Icons.person_outline, validator: Validators.name),
      AuthField(controller: email, label: 'البريد الإلكتروني', icon: Icons.email_outlined,
        validator: Validators.email, keyboardType: TextInputType.emailAddress),
      AuthField(controller: password, label: 'كلمة المرور', icon: Icons.lock_outline,
        validator: Validators.password, secret: true),
      AuthField(controller: confirm, label: 'تأكيد كلمة المرور', icon: Icons.verified_user_outlined,
        validator: (v) => Validators.confirmPassword(v, password.text), secret: true),
      const SizedBox(height: 12),
      ListenableBuilder(listenable: widget.auth, builder: (context, _) => SubmitButton(
        text: 'إنشاء الحساب', loading: widget.auth.isLoading, onPressed: () async {
          if (!form.currentState!.validate()) return;
          final ok = await widget.auth.register(name.text, email.text, password.text);
          if (!context.mounted) return;
          showAuthFeedback(context, widget.auth.message, widget.auth.error);
          if (ok) Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
        })),
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('لدي حساب بالفعل')),
    ])),
  );
}

class ForgotPasswordPage extends StatefulWidget {
  final AuthController auth;
  const ForgotPasswordPage({super.key, required this.auth});
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}
class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  @override
  void dispose() { email.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'استعادة كلمة المرور', subtitle: 'أدخل بريدك الإلكتروني لبدء الاستعادة', icon: Icons.mark_email_read_outlined,
    child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AuthField(controller: email, label: 'البريد الإلكتروني', icon: Icons.email_outlined,
        validator: Validators.email, keyboardType: TextInputType.emailAddress),
      const SizedBox(height: 12),
      ListenableBuilder(listenable: widget.auth, builder: (context, _) => SubmitButton(
        text: 'متابعة', loading: widget.auth.isLoading, onPressed: () async {
          if (!form.currentState!.validate()) return;
          final ok = await widget.auth.forgotPassword(email.text);
          if (!context.mounted) return;
          showAuthFeedback(context, widget.auth.message, widget.auth.error);
          if (ok) Navigator.pushNamed(context, '/reset');
        })),
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('العودة لتسجيل الدخول')),
    ])),
  );
}

class ResetPasswordPage extends StatefulWidget {
  final AuthController auth;
  const ResetPasswordPage({super.key, required this.auth});
  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}
class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final form = GlobalKey<FormState>();
  final code = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  @override
  void dispose() { code.dispose(); password.dispose(); confirm.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'تعيين كلمة مرور جديدة', subtitle: 'أدخل رمز الاستعادة ثم كلمة مرور قوية', icon: Icons.password_rounded,
    child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('الرمز التجريبي: 123456 (لا يتم إرسال بريد فعلي)',
        style: TextStyle(color: Colors.deepOrange, fontSize: 12)),
      const SizedBox(height: 14),
      AuthField(controller: code, label: 'رمز التحقق (6 أرقام)', icon: Icons.pin_outlined,
        validator: Validators.resetCode, keyboardType: TextInputType.number),
      AuthField(controller: password, label: 'كلمة المرور الجديدة', icon: Icons.lock_outline,
        validator: Validators.password, secret: true),
      AuthField(controller: confirm, label: 'تأكيد كلمة المرور', icon: Icons.verified_outlined,
        validator: (v) => Validators.confirmPassword(v, password.text), secret: true),
      const SizedBox(height: 12),
      ListenableBuilder(listenable: widget.auth, builder: (context, _) => SubmitButton(
        text: 'تغيير كلمة المرور', loading: widget.auth.isLoading, onPressed: () async {
          if (!form.currentState!.validate()) return;
          final ok = await widget.auth.resetPassword(code.text, password.text);
          if (!context.mounted) return;
          showAuthFeedback(context, widget.auth.message, widget.auth.error);
          if (ok) Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
        })),
    ])),
  );
}

class HomePage extends StatelessWidget {
  final AuthController auth;
  const HomePage({super.key, required this.auth});
  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'تم تسجيل الدخول بنجاح', subtitle: 'هذه صفحة تأكيد إضافية بعد المصادقة', icon: Icons.check_circle_outline,
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('مرحبًا، ${auth.currentUser?.name ?? 'مستخدم'}', textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      Text(auth.currentUser?.email ?? '', textAlign: TextAlign.center),
      const SizedBox(height: 24),
      FilledButton.icon(onPressed: () {
        auth.logout();
        Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
      }, icon: const Icon(Icons.logout), label: const Text('تسجيل الخروج')),
    ]),
  );
}
