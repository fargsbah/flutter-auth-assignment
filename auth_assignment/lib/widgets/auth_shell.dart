import 'package:flutter/material.dart';

class AuthShell extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;
  const AuthShell({super.key, required this.title, required this.subtitle, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(
          begin: Alignment.topRight, end: Alignment.bottomLeft,
          colors: [Color(0xFFF1F5FF), Color(0xFFF8FAFC), Color(0xFFE8F7F5)],
        )),
        child: SafeArea(child: Center(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 440),
            child: Card(elevation: 8, shadowColor: const Color(0x22364A7C),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              child: Padding(padding: const EdgeInsets.all(26), child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(alignment: Alignment.centerRight, child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: const Color(0xFFE6F0FF), borderRadius: BorderRadius.circular(18)),
                    child: Icon(icon, color: const Color(0xFF3156C7), size: 30),
                  )),
                  const SizedBox(height: 18),
                  Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), height: 1.5)),
                  const SizedBox(height: 25), child,
                ],
              ))),
          ),
        ))),
      ),
    );
  }
}

class AuthField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?) validator;
  final bool secret;
  final TextInputType? keyboardType;
  const AuthField({super.key, required this.controller, required this.label, required this.icon,
    required this.validator, this.secret = false, this.keyboardType});
  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: widget.controller, validator: widget.validator,
      obscureText: widget.secret && hidden,
      keyboardType: widget.keyboardType,
      textDirection: widget.keyboardType == TextInputType.emailAddress ? TextDirection.ltr : null,
      decoration: InputDecoration(
        labelText: widget.label, prefixIcon: Icon(widget.icon),
        suffixIcon: widget.secret ? IconButton(
          tooltip: hidden ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
          onPressed: () => setState(() => hidden = !hidden),
          icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
        ) : null,
      ),
    ),
  );
}

class SubmitButton extends StatelessWidget {
  final String text;
  final bool loading;
  final VoidCallback onPressed;
  const SubmitButton({super.key, required this.text, required this.loading, required this.onPressed});
  @override
  Widget build(BuildContext context) => SizedBox(height: 52, child: FilledButton(
    onPressed: loading ? null : onPressed,
    child: loading ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
        : Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
  ));
}

void showAuthFeedback(BuildContext context, String? message, String? error) {
  if (!context.mounted) return;
  final text = error ?? message;
  if (text == null) return;
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(text), backgroundColor: error == null ? const Color(0xFF13795B) : const Color(0xFFB42318),
  ));
}
