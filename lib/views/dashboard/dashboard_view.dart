import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../widgets/dashboard/greeting_header.dart';
import '../../widgets/dashboard/stat_card.dart';
import '../../widgets/dashboard/quick_action_button.dart';
import '../../widgets/dashboard/transaction_card.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(), // Animasi scroll ala iOS agar halus
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GreetingHeader(name: "Budi"),
              const SizedBox(height: 32),

              // Section Statistik
              const Row(
                children: [
                  StatCard(
                    title: "Omzet Hari Ini",
                    value: "Rp 2.45M",
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                  SizedBox(width: 16),
                  StatCard(
                    title: "Transaksi",
                    value: "42",
                    icon: Icons.shopping_cart_outlined,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Section Quick Actions
              const Text(
                "Aksi Cepat",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  QuickActionButton(
                    label: "Baru",
                    icon: Icons.add_rounded,
                    isPrimary: true,
                    onTap: () => print("Transaksi Baru"),
                  ),
                  const SizedBox(width: 12),
                  QuickActionButton(
                    label: "Menu",
                    icon: Icons.restaurant_menu_rounded,
                    onTap: () => print("Lihat Menu"),
                  ),
                  const SizedBox(width: 12),
                  QuickActionButton(
                    label: "Member",
                    icon: Icons.group_add_rounded,
                    onTap: () => print("Daftar Member"),
                  ),
                  const SizedBox(width: 12),
                  QuickActionButton(
                    label: "Laporan",
                    icon: Icons.bar_chart_rounded,
                    onTap: () => print("Buka Laporan"),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Section History
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Transaksi Terakhir",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Lihat Semua",
                      style: TextStyle(color: AppColors.primary, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Statis Transaction List
              const TransactionCard(
                orderId: "#1204",
                itemsCount: "3",
                total: "Rp 85.000",
                time: "10:45",
              ),
              const TransactionCard(
                orderId: "#1203",
                itemsCount: "1",
                total: "Rp 25.000",
                time: "10:30",
              ),
              const TransactionCard(
                orderId: "#1202",
                itemsCount: "5",
                total: "Rp 156.000",
                time: "10:15",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
