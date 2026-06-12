import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'routes.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/login_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/seller_dashboard_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/admin_panel_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_manager_screen.dart';
import 'models/product.dart';

void main() {
  runApp(const MarketplaceApp());
}

class MarketplaceApp extends StatelessWidget {
  const MarketplaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'Tabuksuhp Marketplace',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          useMaterial3: true,
        ),
        initialRoute: Routes.home,
        routes: {
          Routes.home: (_) => const HomeScreen(),
          Routes.cart: (_) => const CartScreen(),
          Routes.login: (_) => const LoginScreen(),
          Routes.checkout: (_) => const CheckoutScreen(),
          Routes.orders: (_) => const OrderTrackingScreen(),
          Routes.sellerDashboard: (_) => const SellerDashboardScreen(),
          Routes.productManager: (_) => const ProductManagerScreen(),
          Routes.settings: (_) => const SettingsScreen(),
          Routes.adminPanel: (_) => const AdminPanelScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == Routes.productDetail && settings.arguments is Product) {
            return MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: settings.arguments as Product),
            );
          }
          return null;
        },
      ),
    );
  }
}
