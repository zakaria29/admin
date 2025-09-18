import 'dart:convert';

import 'package:admin/models/category_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class CategoryService {
  static Future<List<Category>> getCategories({required String token}) async {
    try {
      final String url = "$baseUrl/category";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;
      if (success) {
        final data = bodyResponse["data"] as List<dynamic>;
        List<Category> result =
            data
                .map((item) => Category.fromJson(item as Map<String, dynamic>))
                .toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
