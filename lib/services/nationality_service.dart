import 'dart:convert';
import 'package:admin/models/nationality_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class NationalityService {
  static Future<List<Nationality>> getNationality({
    required String token,
  }) async {
    try {
      final String url = "$baseUrl/nationality";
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
        List<Nationality> result =
            data
                .map(
                  (item) => Nationality.fromJson(item as Map<String, dynamic>),
                )
                .toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
