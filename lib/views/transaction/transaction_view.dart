import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/dummy_data.dart';
import '../../widgets/product/product_card.dart';
import '../../widgets/transaction/order_sidebar.dart';
import '../../widgets/transaction/payment_modal.dart';

class TransactionView extends StatefulWidget {
  const TransactionView({super.key});

  @override
  State<TransactionView> createState() => _TransactionViewState();
}

class _TransactionViewState extends State<TransactionView> {
  String selectedCategory = "Semua";
  List<Map<String, dynamic>> cart = [];

  void addToCart(Map<String, dynamic> product) {
    if (product['stock'] > 0) {
      setState(() {
        final index = cart.indexWhere((item) => item['id'] == product['id']);
        if (index >= 0) {
          cart[index]['qty']++;
        } else {
          cart.add({...product, 'qty': 1});
        }
      });
      _showNotification(
        message: "${product['name']} ditambah",
        icon: Icons.check,
        backgroundColor: Colors.green,
      );
    } else {
      _showNotification(
        message: "Stok habis!",
        icon: Icons.warning,
        backgroundColor: Colors.red,
      );
    }
  }

  void removeFromCart(int index) {
    setState(() => cart.removeAt(index));
    _showNotification(
      message: "Item dihapus",
      icon: Icons.delete,
      backgroundColor: Colors.orange,
    );
  }

  void _showCheckout() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: PaymentModal(totalHarga: totalHarga, cart: cart),
      ),
    );
  }

  int get totalHarga =>
      cart.fold(0, (sum, item) => sum + (item['price'] * item['qty'] as int));

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 800;
    final filtered = selectedCategory == "Semua"
        ? DummyData.products
        : DummyData.products
              .where((p) => p['category'] == selectedCategory)
              .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFF),
      appBar: AppBar(
        title: const Text(
          "Billing System",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                _buildCategoryList(),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(24),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isTablet ? 4 : 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) => ProductCard(
                      name: filtered[index]['name'],
                      price: "Rp ${filtered[index]['price']}",
                      image: filtered[index]['image'],
                      stock: filtered[index]['stock'],
                      onAdd: () => addToCart(filtered[index]),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isTablet)
            Container(
              width: 380,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(left: BorderSide(color: Color(0xFFEEEEEE))),
              ),
              child: OrderSidebar(
                cart: cart,
                totalHarga: totalHarga,
                onProcess: _showCheckout,
                onRemoveItem: removeFromCart,
              ),
            ),
        ],
      ),
      bottomNavigationBar: isTablet ? null : _buildMobilePayButton(),
    );
  }

  void _showNotification({
    required String message,
    required IconData icon,
    required Color backgroundColor,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Text(message),
          ],
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
        margin: const EdgeInsets.all(15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildCategoryList() {
    List<String> cats = [
      "Semua",
      ...DummyData.categories.map((e) => e['name'] as String),
    ];
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        itemCount: cats.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 10),
          child: ChoiceChip(
            label: Text(cats[index]),
            selected: selectedCategory == cats[index],
            onSelected: (v) => setState(() => selectedCategory = cats[index]),
            selectedColor: AppColors.primary,
            labelStyle: TextStyle(
              color: selectedCategory == cats[index]
                  ? Colors.white
                  : AppColors.textLight,
            ),
            showCheckmark: false,
          ),
        ),
      ),
    );
  }

  Widget _buildMobilePayButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: ElevatedButton(
        onPressed: cart.isEmpty ? null : _showCheckout,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          minimumSize: const Size(double.infinity, 55),
        ),
        child: Text(
          "Bayar • Rp $totalHarga",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
