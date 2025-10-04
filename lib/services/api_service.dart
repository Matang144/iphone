// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:3001/products";

  Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load products");
    }
  }

  Future<void> addProduct(String name, double price) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "price": price}),
    );
  }

  // ✅ เปลี่ยนให้ id รับ dynamic แล้วแปลงเป็น string ตอนเรียก
  Future<void> updateProduct(dynamic id, String name, double price) async {
    final idStr = Uri.encodeComponent(id.toString());
    await http.put(
      Uri.parse("$baseUrl/$idStr"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "price": price}),
    );
  }

  Future<void> deleteProduct(dynamic id) async {
    final idStr = Uri.encodeComponent(id.toString());
    await http.delete(Uri.parse("$baseUrl/$idStr"));
  }
}
