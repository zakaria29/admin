import 'dart:convert';

import 'package:admin/models/payment_model.dart';
import 'package:admin/models/player_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class PlayerService {
  static Future<List<Player>> getPlayers({
    required String token,
    required String clubId,
    String? search,
  }) async {
    try {
      final String url =
          "$baseUrl/user/club/player/$clubId${search != null ? "?search=$search" : ""}";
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
        List<Player> result =
            data
                .map((item) => Player.fromJson(item as Map<String, dynamic>))
                .toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, dynamic>> createPlayer({
    required String token,
    required Player player,
    required String clubId,
  }) async {
    try {
      final String url = "$baseUrl/user/register/player";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      var request = http.MultipartRequest("POST", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["email"] = player.email ?? "";
      request.fields["password"] = player.email ?? "";
      request.fields["jersey_number"] = player.jerseyNumber ?? "";
      request.fields["address"] = player.address;
      request.fields["biography"] = player.biography;
      request.fields["roleId"] = playerRoleId;
      request.fields["categoryId"] = player.categoryId;
      request.fields["positionId"] = player.positionId ?? "";
      request.fields["nationalityId"] = player.nationalityId ?? "";
      request.fields["clubId"] = clubId;
      request.fields["status"] = "true";
      request.fields["firstname"] = player.firstname;
      request.fields["lastname"] = player.lastname;
      request.fields["gender"] = player.gender;
      request.fields["dateOfBirth"] = player.dateOfBirth;
      request.fields["appearance"] = player.appearance;
      request.fields["goalsScore"] = player.goalsScore;
      request.fields["dateOfJoin"] = player.dateOfJoin;
      request.fields["phone"] = player.phone;
      request.fields["jersey_number"] = player.jerseyNumber ?? "";

      if (player.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", player.file!.path),
        );
      }

      final response = await request.send();
      final bodyStream = await response.stream.bytesToString();
      final bodyResponse = jsonDecode(bodyStream);
      bool success = bodyResponse["success"] as bool;
      String message = bodyResponse["message"] as String;
      return {"success": success, "message": message};
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<Map<String, dynamic>> editPlayer({
    required String token,
    required Player player,
    required String clubId,
  }) async {
    try {
      final String url = "$baseUrl/user/${player.uuid}";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      var request = http.MultipartRequest("PUT", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["email"] = player.email ?? "";
      request.fields["password"] = player.email ?? "";
      request.fields["jersey_number"] = player.jerseyNumber ?? "";
      request.fields["address"] = player.address;
      request.fields["biography"] = player.biography;
      request.fields["roleId"] = playerRoleId;
      request.fields["categoryId"] = player.categoryId;
      request.fields["positionId"] = player.positionId ?? "";
      request.fields["nationalityId"] = player.nationalityId ?? "";
      request.fields["clubId"] = clubId;
      request.fields["status"] = "true";
      request.fields["firstname"] = player.firstname;
      request.fields["lastname"] = player.lastname;
      request.fields["gender"] = player.gender;
      request.fields["dateOfBirth"] = player.dateOfBirth;
      request.fields["appearance"] = player.appearance;
      request.fields["goalsScore"] = player.goalsScore;
      request.fields["dateOfJoin"] = player.dateOfJoin;
      request.fields["phone"] = player.phone;

      if (player.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", player.file!.path),
        );
      }

      final response = await request.send();
      final bodyStream = await response.stream.bytesToString();
      final bodyResponse = jsonDecode(bodyStream);
      bool success = bodyResponse["success"] as bool;
      String message = bodyResponse["message"] as String;
      return {"success": success, "message": message};
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<List<PlayerPosition>> getPlayerPositions({
    required String token,
  }) async {
    try {
      final String url = "$baseUrl/position";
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
        List<PlayerPosition> result =
            data
                .map(
                  (item) =>
                      PlayerPosition.fromJson(item as Map<String, dynamic>),
                )
                .toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, Payment>> getPayment({
    required String userId,
    required String token,
  }) async {
    try {
      final String url = "$baseUrl/payment/admin/$userId";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body) as Map<String, dynamic>;
      final data = bodyResponse["data"]["paymentBill"] as Map<String, dynamic>;
      final result = data.map((key, item) {
        return MapEntry(key, Payment.fromJson(item));
      });
      return result;
    } catch (e) {
      return {};
    }
  }

  static Future<Map<String, dynamic>> confirmPayment({
    required String token,
    required String uuid,
  }) async {
    try {
      final String url = "$baseUrl/payment/confirm/$uuid";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.put(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;
      String message = bodyResponse["message"] as String;
      return {"success": success, "message": message};
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<Map<String, dynamic>> resetPassword({
    required String token,
    required String password,
    required String uuid,
  }) async {
    try {
      String url = "$baseUrl/user/reset-password/Admin/$uuid";
      Uri uri = Uri.parse(url);
      String bearerToken = "Bearer $token";
      final response = await http.put(
        uri,
        body: jsonEncode({"newPassword": password}),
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
