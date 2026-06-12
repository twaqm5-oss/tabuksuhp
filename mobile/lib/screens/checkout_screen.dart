import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('الدفع')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ملخص الطلب', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: state.cartItems.length,
                itemBuilder: (context, index) {
                  final item = state.cartItems[index];
                  return ListTile(
                    title: Text(item.product.name),
                    subtitle: Text('الكمية: ${item.quantity}'),
                    trailing: Text('${(item.product.price * item.quantity).toStringAsFixed(2)} ر.س'),
                  );
                },
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الإجمالي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('${state.cartTotal.toStringAsFixed(2)} ر.س', style: const TextStyle(fontSize: 18, color: Colors.indigo)),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                state.placeOrder();
                Navigator.popUntil(context, ModalRoute.withName('/'));
              },
              child: const Text('تأكيد الدفع'),
            ),
          ],
        ),
      ),
    );
  }
}
