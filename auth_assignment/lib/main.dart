import 'package:flutter/material.dart';
import 'controllers/auth_controller.dart';
import 'repositories/demo_auth_repository.dart';
import 'screens/auth_pages.dart';

void main() => runApp(const AuthAssignmentApp());

class AuthAssignmentApp extends StatefulWidget {
  const AuthAssignmentApp({super.key});
  @override
  State<AuthAssignmentApp> createState() => _AuthAssignmentAppState();
}

class _AuthAssignmentAppState extends State<AuthAssignmentApp> {
  late final AuthController auth = AuthController(DemoAuthRepository());
  @override
  void dispose() { auth.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'بوابة الحساب | Auth Portal', debugShowCheckedModeBanner: false,
    locale: const Locale('ar'),
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3156C7)),
      scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      ),
    ),
    initialRoute: '/login',
    routes: {
      '/login': (_) => LoginPage(auth: auth),
      '/register': (_) => RegisterPage(auth: auth),
      '/forgot': (_) => ForgotPasswordPage(auth: auth),
      '/reset': (_) => ResetPasswordPage(auth: auth),
      '/home': (_) => HomePage(auth: auth),
    },
  );
}
