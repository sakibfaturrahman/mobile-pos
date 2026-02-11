import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          // Sisi Kiri: Animasi Gambar/Ilustrasi (Hanya muncul di Tablet/PC)
          if (MediaQuery.of(context).size.width > 800)
            Expanded(
              child: TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 800),
                builder: (context, double value, child) {
                  return Opacity(
                    opacity: value,
                    child: Container(
                      color: AppColors.primary.withOpacity(0.05),
                      child: Center(
                        // Gunakan Icon yang lebih modern
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome_motion_rounded,
                              size: 120,
                              color: AppColors.primary,
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              "The Modern POS",
                              style: TextStyle(
                                fontSize: 24,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

          // Sisi Kanan: Form Login
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Animasi Slide Up untuk Judul
                  _animatedEntrance(
                    delay: 200,
                    child: const Text(
                      "Welcome Back!",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  _animatedEntrance(
                    delay: 400,
                    child: _buildTextField(
                      "Username",
                      Icons.alternate_email_rounded,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _animatedEntrance(
                    delay: 600,
                    child: _buildTextField(
                      "Password",
                      Icons.lock_open_rounded,
                      isPassword: true,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Tombol Interaktif dengan Efek Scale
                  _animatedEntrance(delay: 800, child: _buildAnimatedButton()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk Animasi Muncul
  Widget _animatedEntrance({required int delay, required Widget child}) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: delay),
      curve: Curves.easeOutCubic,
      builder: (context, double value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }

  Widget _buildAnimatedButton() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: _isHovered ? 10 : 0,
              shadowColor: AppColors.primary.withOpacity(0.4),
            ),
            child: const Text(
              "Masuk ke Kasir",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    IconData icon, {
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: AppColors.textLight, fontSize: 14),
          prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }
}
