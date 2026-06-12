import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/product.dart';

class ProductManagerScreen extends StatefulWidget {
  const ProductManagerScreen({super.key});

  @override
  State<ProductManagerScreen> createState() => _ProductManagerScreenState();
}

class _ProductManagerScreenState extends State<ProductManagerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageUrlController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80, maxWidth: 1200);
    if (result == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(result.path)}';
    final savedFile = await File(result.path).copy('${appDir.path}/$fileName');
    _imageUrlController.text = savedFile.path;
  }

  void _showAddProductDialog(AppState state) {
    _nameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _imageUrlController.text = '';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('إضافة منتج جديد'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'اسم المنتج'),
                    validator: (value) => value?.isEmpty == true ? 'يرجى إدخال اسم المنتج' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(labelText: 'الوصف'),
                    validator: (value) => value?.isEmpty == true ? 'يرجى إدخال وصف المنتج' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'السعر'),
                    validator: (value) {
                      if (value?.isEmpty == true) return 'يرجى إدخال السعر';
                      if (double.tryParse(value!) == null) return 'السعر غير صالح';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _imageUrlController,
                          decoration: const InputDecoration(labelText: 'رابط صورة المنتج أو مسارها المحلي'),
                          validator: (value) => value?.isEmpty == true ? 'يرجى إدخال رابط الصورة أو اختيارها' : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _pickImage,
                        child: const Text('اختر صورة'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState?.validate() != true) return;
                final product = Product(
                  id: 'p${Random().nextInt(100000)}',
                  name: _nameController.text.trim(),
                  description: _descriptionController.text.trim(),
                  price: double.parse(_priceController.text.trim()),
                  imageUrl: _imageUrlController.text.trim(),
                );
                state.addProduct(product);
                Navigator.pop(context);
              },
              child: const Text('حفظ المنتج'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final products = state.products;

    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المنتجات')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddProductDialog(state),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: state.loadingProducts
            ? const Center(child: CircularProgressIndicator())
            : products.isEmpty
                ? const Center(child: Text('لا يوجد منتجات بعد. أضف أول منتج باستخدام الزر أسفل الشاشة.'))
                : ListView.separated(
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const Divider(height: 24),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey.shade700)),
                        leading: product.hasLocalImage
                          ? Image.file(File(product.imageUrl), width: 64, height: 64, fit: BoxFit.cover)
                          : Image.network(product.imageUrl, width: 64, height: 64, fit: BoxFit.cover),
                        title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(product.description),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text('${product.price.toStringAsFixed(2)} ر.س', style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => state.removeProduct(product.id),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
