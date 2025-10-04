// lib/pages/product_form_page.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ProductFormPage extends StatefulWidget {
  final Map<String, dynamic>? product;
  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  final ApiService api = ApiService();
  late TextEditingController nameController;
  late TextEditingController priceController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product?["name"] ?? "");
    priceController =
        TextEditingController(text: widget.product?["price"]?.toString() ?? "");
  }

  void save() async {
    if (_formKey.currentState!.validate()) {
      final name = nameController.text;
      final price = double.tryParse(priceController.text) ?? 0;

      if (widget.product == null) {
        await api.addProduct(name, price);
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("เพิ่มสินค้าสำเร็จ")));
      } else {
        final id = widget.product!["id"] ?? widget.product!["_id"]; // ✅
        await api.updateProduct(id, name, price);
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("แก้ไขสินค้าสำเร็จ")));
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? "เพิ่มสินค้า" : "แก้ไขสินค้า"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "ชื่อสินค้า"),
                validator: (v) =>
                    v == null || v.isEmpty ? "กรุณากรอกชื่อสินค้า" : null,
              ),
              TextFormField(
                controller: priceController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "ราคา"),
                validator: (v) =>
                    v == null || v.isEmpty ? "กรุณากรอกราคา" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: save,
                child: const Text("บันทึก"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
