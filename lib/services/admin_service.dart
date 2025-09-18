import 'dart:convert';
import 'package:admin/models/admin_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class AdminService {
  static Future<Admin?> getAdminDetail(String uuid, String token) async {
    try {
      final String url = "$baseUrl/user/$uuid";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;

      if (success) {
        final data = bodyResponse["data"] as Map<String, dynamic>;
        return Admin(
          uuid: data["uuid"],
          firstname: data["firstname"],
          lastname: data["lastname"],
          phone: data["phone"],
          gender: data["gender"],
          dateOfJoin: data["dateOfJoin"],
          address: data["address"],
          biography: data["biography"],
          image: data["image"],
          role: data["role"],
          dateOfBirth: data["dateOfBirth"],
          category: data["category"],
          categoryLevel: data["categoryLevel"],
          club: data["club"],
          age: data["age"],
          status: data["status"],
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> resetPassword({
    required String token,
    required String password,
    required String newPassword,
    required String confirmationPassword,
  }) async {
    try {
      String url = "$baseUrl/user/reset-password";
      Uri uri = Uri.parse(url);
      String bearerToken = "Bearer $token";
      final response = await http.put(
        uri,
        body: jsonEncode({
          "password": password,
          "newPassword": newPassword,
          "confirmationPassword": confirmationPassword,
        }),
        headers: {
          "Authorization": bearerToken, // Add Basic Auth header
          "Content-Type": "application/json",
        },
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;
      String message = bodyResponse["message"] as String;
      return {"success": success, "message": message};
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }
}
