import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../routes.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../app_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().initializeProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final products = state.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabuksuhp Marketplace'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, Routes.cart),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text('القائمة', style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('تسجيل الدخول'),
              onTap: () => Navigator.pushNamed(context, Routes.login),
            ),
            ListTile(
              leading: const Icon(Icons.track_changes),
              title: const Text('تتبع الطلبات'),
              onTap: () => Navigator.pushNamed(context, Routes.orders),
            ),
            ListTile(
              leading: const Icon(Icons.store),
              title: const Text('لوحة البائع'),
              onTap: () => Navigator.pushNamed(context, Routes.sellerDashboard),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('الإعدادات'),
              onTap: () => Navigator.pushNamed(context, Routes.settings),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('منتجات مميزة', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            if (state.loadingProducts)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (products.isEmpty)
              const Expanded(child: Center(child: Text('لا توجد منتجات حالياً')))
            else
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final item = products[index];
                    return ProductCard(
                      product: item,
                      onTap: () => Navigator.pushNamed(
                        context,
                        Routes.productDetail,
                        arguments: item,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
