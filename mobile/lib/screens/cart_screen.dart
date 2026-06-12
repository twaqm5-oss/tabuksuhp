import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../routes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('سلة المشتريات')),
      body: state.cartItems.isEmpty
          ? const Center(child: Text('السلة فارغة'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.cartItems.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final item = state.cartItems[index];
                        return ListTile(
                          title: Text(item.product.name),
                          subtitle: Text('الكمية: ${item.quantity}'),
                          trailing: Text('${(item.product.price * item.quantity).toStringAsFixed(2)} ر.س'),
                          leading: IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => state.removeFromCart(item.product.id),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('الإجمالي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('${state.cartTotal.toStringAsFixed(2)} ر.س', style: const TextStyle(fontSize: 18, color: Colors.indigo)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, Routes.checkout),
                    child: const Text('المتابعة للدفع'),
                  ),
                ],
              ),
            ),
    );
  }
}
