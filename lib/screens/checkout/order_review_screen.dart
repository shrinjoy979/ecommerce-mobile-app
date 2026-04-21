import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../data/dummy_products.dart';
import '../../widgets/cart_item_tile.dart';
import 'order_success_screen.dart';

class OrderReviewScreen extends StatelessWidget {
  const OrderReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderItems = dummyProducts.take(2).toList();
    final subtotal = orderItems.fold<double>(0, (sum, item) => sum + item.price);
    const shipping = 10.00;
    const tax = 5.00;
    final total = subtotal + shipping + tax;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Review'),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderSuccessScreen(),
                  ),
                      (route) => false,
                );
              },
              child: const Text(
                'Place Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  ...orderItems.map((item) => CartItemTile(product: item)),
                  const SizedBox(height: 10),
                  _infoCard(
                    title: 'Shipping Address',
                    child: const Text(
                      'Shrinjoy Saha\nKolkata, West Bengal\nIndia - 700001\nPhone: +91 12121212',
                      style: TextStyle(height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _infoCard(
                    title: 'Payment Method',
                    child: const Text(
                      'Credit / Debit Card\n**** **** **** 2456',
                      style: TextStyle(height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _infoCard(
                    title: 'Price Details',
                    child: Column(
                      children: [
                        _priceRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
                        const SizedBox(height: 8),
                        _priceRow('Shipping', '\$${shipping.toStringAsFixed(2)}'),
                        const SizedBox(height: 8),
                        _priceRow('Tax', '\$${tax.toStringAsFixed(2)}'),
                        const Divider(height: 24),
                        _priceRow(
                          'Total',
                          '\$${total.toStringAsFixed(2)}',
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isBold = false}) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textLight,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: isBold ? 16 : 14,
          ),
        ),
      ],
    );
  }
}