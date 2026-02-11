import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class TransactionCard extends StatelessWidget {
  final String orderId;
  final String total;
  final String time;
  final String itemsCount;

  const TransactionCard({
    super.key,
    required this.orderId,
    required this.total,
    required this.time,
    required this.itemsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: AppColors.textLight,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Order $orderId",
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.textMain,
                  ),
                ),
                Text(
                  "$itemsCount Items • $total",
                  style: const TextStyle(
                    color: AppColors.textLight,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: AppColors.textLight, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
