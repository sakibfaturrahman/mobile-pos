import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/dummy_data.dart';

class PaymentModal extends StatefulWidget {
  final int totalHarga;
  final List<Map<String, dynamic>> cart;

  const PaymentModal({super.key, required this.totalHarga, required this.cart});

  @override
  State<PaymentModal> createState() => _PaymentModalState();
}

class _PaymentModalState extends State<PaymentModal> {
  String orderType = "Dine In";
  String selectedPayment = "Tunai";
  int? selectedTableId;
  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double pajak = widget.totalHarga * 0.1;
    double totalAkhir = widget.totalHarga + pajak;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Konfirmasi Transaksi",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // 1. TIPE PESANAN
            const Text(
              "Tipe Pesanan",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildOrderTypeCard("Dine In", Icons.restaurant_rounded),
                const SizedBox(width: 12),
                _buildOrderTypeCard("Take Away", Icons.local_mall_rounded),
              ],
            ),
            const SizedBox(height: 24),

            // 2. PILIH MEJA (Hanya jika Dine In)
            if (orderType == "Dine In") ...[
              const Text(
                "Pilih Meja",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: DummyTableData.tables.length,
                  itemBuilder: (context, index) {
                    final table = DummyTableData.tables[index];
                    bool isAvailable = table['status'] == 'available';
                    bool isSelected = selectedTableId == table['id'];

                    return InkWell(
                      onTap: isAvailable
                          ? () => setState(() => selectedTableId = table['id'])
                          : null,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : (isAvailable
                                    ? Colors.white
                                    : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "${table['id']}",
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : (isAvailable
                                        ? AppColors.textMain
                                        : Colors.grey.shade500),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],

            // 3. RINGKASAN & CATATAN
            const Text(
              "Ringkasan & Catatan",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  ...widget.cart
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${item['qty']}x ${item['name']}",
                                style: const TextStyle(fontSize: 13),
                              ),
                              Text("Rp ${item['price'] * item['qty']}"),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  const Divider(),
                  TextField(
                    controller: noteController,
                    maxLines: 2,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: "Tambahkan catatan pesanan...",
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 4. METODE PEMBAYARAN
            const Text(
              "Metode Pembayaran",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildPaymentMethod("Tunai", Icons.payments),
                const SizedBox(width: 8),
                _buildPaymentMethod("QRIS", Icons.qr_code_2),
                const SizedBox(width: 8),
                _buildPaymentMethod("Bank", Icons.credit_card),
              ],
            ),
            const SizedBox(height: 32),

            // 5. RINCIAN BIAYA
            _buildPriceRow("Subtotal", "Rp ${widget.totalHarga}"),
            _buildPriceRow("Pajak (10%)", "Rp ${pajak.toInt()}"),
            if (orderType == "Dine In" && selectedTableId != null)
              _buildPriceRow("Nomor Meja", "$selectedTableId"),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Akhir",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Rp ${totalAkhir.toInt()}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: (orderType == "Dine In" && selectedTableId == null)
                    ? null
                    : () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Selesaikan Pembayaran",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTypeCard(String label, IconData icon) {
    bool isSelected = orderType == label;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() {
          orderType = label;
          if (label == "Take Away") selectedTableId = null;
        }),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey.shade200,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.textLight,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textMain,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethod(String label, IconData icon) {
    bool isSelected = selectedPayment == label;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => selectedPayment = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withOpacity(0.1)
                : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.transparent,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? AppColors.primary : AppColors.textLight,
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: isSelected ? AppColors.primary : AppColors.textMain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textLight)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
