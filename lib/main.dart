import 'package:flutter/material.dart';
import 'core/constants/colors.dart';
// import 'views/dashboard/dashboard_view.dart'; // Import dashboard baru
import 'views/transaction/transaction_view.dart'; // Import transaction view

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafe Kasir 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          surface:
              AppColors.background, // Di Material 3 terbaru gunakan surface
        ),
        fontFamily: 'Roboto',
      ),
      // Langsung diarahkan ke DashboardView
      home: const TransactionView(),
    );
  }
}
