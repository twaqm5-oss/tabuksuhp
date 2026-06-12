import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('تتبع الطلبات')),
      body: state.orders.isEmpty
          ? const Center(child: Text('لا توجد طلبات حتى الآن'))
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                final order = state.orders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('طلب ${order.id}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 8),
                        Text('الحالة: ${order.status}'),
                        const SizedBox(height: 8),
                        Column(
                          children: order.items.map((item) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Text(item.product.name)),
                                Text('x${item.quantity}'),
                              ],
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 8),
                        Text('الإجمالي: ${order.total.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
