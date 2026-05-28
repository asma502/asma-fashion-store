import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade, _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fade  = CurvedAnimation(parent: _ctrl, curve: const Interval(0, 0.6, curve: Curves.easeIn));
    _scale = CurvedAnimation(parent: _ctrl, curve: const Interval(0, 0.6, curve: Curves.easeOutBack));
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _goLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [AppColors.navy, AppColors.blue, Color(0xFF0D2244)],
            stops: [0, 0.6, 1],
          ),
        ),
        child: Stack(
          children: [
            // Decorative circles
            Center(child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold.withOpacity(0.15), width: 1),
              ),
            )),
            Center(child: Container(
              width: 220, height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold.withOpacity(0.25), width: 1),
              ),
            )),
            // Content
            FadeTransition(
              opacity: _fade,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _scale,
                      child: Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [AppColors.gold, AppColors.goldLight],
                            begin: Alignment.topLeft, end: Alignment.bottomRight,
                          ),
                          boxShadow: [BoxShadow(color: AppColors.gold.withOpacity(0.4), blurRadius: 30, spreadRadius: 5)],
                        ),
                        child: const Icon(Icons.checkroom_rounded, color: AppColors.navy, size: 44),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text('ASMA',
                      style: GoogleFonts.playfairDisplay(
                        color: AppColors.gold, fontSize: 48, fontWeight: FontWeight.w900, letterSpacing: 8,
                      ),
                    ),
                    Text('FASHION',
                      style: GoogleFonts.playfairDisplay(
                        color: AppColors.gold.withOpacity(0.6), fontSize: 18, fontWeight: FontWeight.w400, letterSpacing: 10,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: 60, height: 1,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [Colors.transparent, AppColors.gold, Colors.transparent]),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('LUXURY · STYLE · ELEGANCE',
                      style: GoogleFonts.montserrat(
                        color: Colors.white.withOpacity(0.5), fontSize: 11, letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 80),
                    ElevatedButton(
                      onPressed: _goLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.navy,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                        elevation: 8,
                        shadowColor: AppColors.gold.withOpacity(0.5),
                      ),
                      child: Text('GET STARTED',
                        style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Footer
            Positioned(
              bottom: 32, left: 0, right: 0,
              child: Text('© 2025 Asma Fashion', textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(color: Colors.white.withOpacity(0.3), fontSize: 10, letterSpacing: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
