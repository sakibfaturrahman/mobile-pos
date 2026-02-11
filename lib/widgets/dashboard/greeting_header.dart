import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class GreetingHeader extends StatelessWidget {
  final String name;
  const GreetingHeader({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Selamat Pagi, $name! 👋",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500, // Tidak terlalu bold agar bersih
                color: AppColors.textMain,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Shift: Pagi (08:00 - 16:00)",
              style: TextStyle(color: AppColors.textLight, fontSize: 14),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_outline, color: AppColors.primary),
        ),
      ],
    );
  }
}
