import 'dart:convert';

import 'package:admin/models/notification_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class NotificationService {
  static Future<List<Notification>> getNotification({
    required String token,
    required String userId,
  }) async {
    try {
      final String url = "$baseUrl/notification/$userId";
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
        List<Notification> result =
            data.map((item) => Notification.fromJson(item)).toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, dynamic>> markAsRead({
    required String token,
    required String uuid,
  }) async {
    try {
      String url = "$baseUrl/notification/$uuid";
      Uri uri = Uri.parse(url);
      String bearerToken = "Bearer $token";
      final response = await http.put(
        uri,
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
