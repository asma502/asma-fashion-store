// lib/screens/register_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../providers/app_provider.dart';
import 'main_navigation.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl    = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _passCtrl    = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _agree = false;
  bool _obsPass = true, _obsConfirm = true;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
    _passCtrl.dispose(); _confirmCtrl.dispose(); super.dispose();
  }

  Future<void> _register() async {
    final auth = context.read<AuthProvider>();
    auth.clearError();

    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty ||
        _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')));
      return;
    }
    if (_passCtrl.text != _confirmCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')));
      return;
    }
    if (_passCtrl.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be at least 6 characters')));
      return;
    }

    final ok = await auth.register(
      _nameCtrl.text.trim(),
      _emailCtrl.text.trim(),
      _passCtrl.text,
      _phoneCtrl.text.trim(),
    );

    if (ok && mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainNavigation()),
        (r) => false);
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
            colors: [AppColors.navy, Color(0xFF0D2244)])),
        child: SafeArea(child: SingleChildScrollView(child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(30, 30, 30, 20),
            child: Row(children: [
              GestureDetector(onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios, color: AppColors.gold, size: 20)),
              const SizedBox(width: 12),
              Text('ASMA FASHION',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.gold, fontSize: 22,
                    fontWeight: FontWeight.w900, letterSpacing: 3)),
            ])),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 40, offset: const Offset(0, 12))]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Create Account',
                style: GoogleFonts.playfairDisplay(
                    color: AppColors.navy, fontSize: 22, fontWeight: FontWeight.w700)),
              Text('Join the Asma Fashion family',
                style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
              const SizedBox(height: 20),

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

              _field('Full Name', 'Your full name', _nameCtrl, false, TextInputType.name),
              const SizedBox(height: 14),
              _field('Email Address', 'you@example.com', _emailCtrl, false, TextInputType.emailAddress),
              const SizedBox(height: 14),
              _field('Phone Number', '+94 77 000 0000', _phoneCtrl, false, TextInputType.phone),
              const SizedBox(height: 14),
              _fieldPass('Password', 'Min 6 characters', _passCtrl, _obsPass,
                  () => setState(() => _obsPass = !_obsPass)),
              const SizedBox(height: 14),
              _fieldPass('Confirm Password', 'Repeat password', _confirmCtrl, _obsConfirm,
                  () => setState(() => _obsConfirm = !_obsConfirm)),
              const SizedBox(height: 16),

              Row(children: [
                Checkbox(
                  value: _agree,
                  onChanged: (v) => setState(() => _agree = v ?? false),
                  activeColor: AppColors.gold,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
                Expanded(child: RichText(text: TextSpan(
                  style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 11),
                  children: [
                    const TextSpan(text: 'I agree to '),
                    TextSpan(text: 'Terms & Conditions',
                      style: GoogleFonts.montserrat(
                          color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 11)),
                  ]))),
              ]),
              const SizedBox(height: 16),

              SizedBox(width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: (_agree && !auth.loading) ? _register : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold, foregroundColor: AppColors.navy,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4, shadowColor: AppColors.gold.withOpacity(0.4)),
                  child: auth.loading
                      ? const SizedBox(width: 22, height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.navy))
                      : Text('CREATE ACCOUNT',
                          style: GoogleFonts.montserrat(
                              fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 2)))),
              const SizedBox(height: 14),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Already have an account? ',
                  style: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12)),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text('Sign In',
                    style: GoogleFonts.montserrat(
                        color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w700))),
              ]),
            ])),
          const SizedBox(height: 40),
        ]))),
      ),
    );
  }

  Widget _field(String label, String hint, TextEditingController ctrl,
      bool obscure, TextInputType type) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(),
        style: GoogleFonts.montserrat(
            fontSize: 10, fontWeight: FontWeight.w700,
            color: AppColors.blue, letterSpacing: 0.5)),
      const SizedBox(height: 5),
      TextField(
        controller: ctrl,
        obscureText: obscure,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
          filled: true, fillColor: AppColors.offWhite,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          isDense: true),
        style: GoogleFonts.montserrat(fontSize: 13)),
    ]);
  }

  Widget _fieldPass(String label, String hint, TextEditingController ctrl,
      bool obs, VoidCallback toggle) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(),
        style: GoogleFonts.montserrat(
            fontSize: 10, fontWeight: FontWeight.w700,
            color: AppColors.blue, letterSpacing: 0.5)),
      const SizedBox(height: 5),
      TextField(
        controller: ctrl,
        obscureText: obs,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.montserrat(color: AppColors.gray, fontSize: 12),
          filled: true, fillColor: AppColors.offWhite,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0D9CC))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          isDense: true,
          suffixIcon: IconButton(
            icon: Icon(obs ? Icons.visibility_off : Icons.visibility,
                color: AppColors.gray, size: 18),
            onPressed: toggle)),
        style: GoogleFonts.montserrat(fontSize: 13)),
    ]);
  }
}
