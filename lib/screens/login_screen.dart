// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../providers/app_provider.dart';
import 'register_screen.dart';
import 'main_navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose(); _passCtrl.dispose(); super.dispose();
  }

  Future<void> _login() async {
    final auth = context.read<AuthProvider>();
    auth.clearError();

    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')));
      return;
    }

    final ok = await auth.login(_emailCtrl.text, _passCtrl.text);
    if (ok && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainNavigation()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.center,
            colors: [AppColors.navy, Color(0xFF0D2244)]),
        ),
        child: SafeArea(child: SingleChildScrollView(child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(30, 40, 30, 30),
            child: Column(children: [
              Text('ASMA FASHION',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.gold, fontSize: 28,
                    fontWeight: FontWeight.w900, letterSpacing: 4)),
              const SizedBox(height: 4),
              Text('LUXURY · STYLE · ELEGANCE',
                style: GoogleFonts.montserrat(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 10, letterSpacing: 3)),
            ])),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 40, offset: const Offset(0, 12))]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Welcome Back',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.navy, fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('Sign in to your account',
                style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
              const SizedBox(height: 24),

              // Error banner
              if (auth.error.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFEF9A9A))),
                  child: Row(children: [
                    const Icon(Icons.error_outline, color: Color(0xFFC62828), size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(auth.error,
                        style: const TextStyle(color: Color(0xFFC62828), fontSize: 13))),
                  ])),

              _buildField('Email Address', 'you@example.com', _emailCtrl, false),
              const SizedBox(height: 16),
              _buildPasswordField(),
              Align(alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => _showForgotPassword(context),
                  child: Text('Forgot Password?',
                    style: GoogleFonts.montserrat(
                        color: AppColors.blueMid, fontSize: 11, fontWeight: FontWeight.w600)))),
              const SizedBox(height: 8),
              SizedBox(width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: auth.loading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue, foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4, shadowColor: AppColors.blue.withOpacity(0.4)),
                  child: auth.loading
                      ? const SizedBox(width: 22, height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : Text('SIGN IN',
                          style: GoogleFonts.montserrat(
                              fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 2)))),
              const SizedBox(height: 18),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text("Don't have an account? ",
                  style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
                GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  child: Text('Register',
                    style: GoogleFonts.montserrat(
                        color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w700))),
              ]),
            ])),
          const SizedBox(height: 40),
        ]))),
      ),
    );
  }

  Widget _buildField(String label, String hint,
      TextEditingController ctrl, bool obscure) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(),
        style: GoogleFonts.montserrat(
            fontSize: 10, fontWeight: FontWeight.w700,
            color: AppColors.blue, letterSpacing: 0.5)),
      const SizedBox(height: 6),
      TextField(
        controller: ctrl,
        obscureText: obscure,
        keyboardType: label.contains('Email')
            ? TextInputType.emailAddress : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 13),
          filled: true, fillColor: AppColors.offWhite,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14)),
        style: GoogleFonts.montserrat(fontSize: 14)),
    ]);
  }

  Widget _buildPasswordField() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('PASSWORD',
        style: GoogleFonts.montserrat(
            fontSize: 10, fontWeight: FontWeight.w700,
            color: AppColors.blue, letterSpacing: 0.5)),
      const SizedBox(height: 6),
      TextField(
        controller: _passCtrl,
        obscureText: _obscure,
        decoration: InputDecoration(
          hintText: '••••••••',
          hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 13),
          filled: true, fillColor: AppColors.offWhite,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: IconButton(
            icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
                color: AppColors.gray, size: 20),
            onPressed: () => setState(() => _obscure = !_obscure))),
        style: GoogleFonts.montserrat(fontSize: 14)),
    ]);
  }

  void _showForgotPassword(BuildContext context) {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text('Reset Password',
        style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700)),
      content: TextField(controller: ctrl,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: 'Enter your email',
          hintStyle: GoogleFonts.montserrat(color: AppColors.gray))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('Cancel')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold),
          onPressed: () async {
            await context.read<AuthProvider>().resetPassword(ctrl.text);
            if (context.mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password reset email sent!')));
            }
          },
          child: const Text('Send', style: TextStyle(color: AppColors.navy))),
      ]));
  }
}
