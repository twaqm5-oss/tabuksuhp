import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('اللغة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: state.locale,
              items: const [
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (value) {
                if (value != null) {
                  state.setLocale(value);
                }
              },
            ),
            const SizedBox(height: 24),
            const Text('العملة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: state.currency,
              items: const [
                DropdownMenuItem(value: 'SAR', child: Text('ريال سعودي')),
                DropdownMenuItem(value: 'USD', child: Text('دولار أمريكي')),
              ],
              onChanged: (value) {
                if (value != null) {
                  state.setCurrency(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
