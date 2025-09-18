import 'dart:convert';
import 'dart:io';

import 'package:admin/models/coach_model.dart';
import 'package:admin/models/salary_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class CoachService {
  static Future<List<Coach>> getCoachs({
    required String token,
    required String clubId,
    String? search,
  }) async {
    try {
      final String url =
          "$baseUrl/user/club/coach/$clubId${search != null ? "?search=$search" : ""}";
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
        List<Coach> result =
            data
                .map((item) => Coach.fromJson(item as Map<String, dynamic>))
                .toList();
        return result;
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, dynamic>> createCoach({
    required String token,
    required Coach coach,
    required String clubId,
  }) async {
    try {
      final String url = "$baseUrl/user/register/coach";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      var request = http.MultipartRequest("POST", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["email"] = coach.email ?? "";
      request.fields["password"] = coach.email ?? "";
      request.fields["address"] = coach.address;
      request.fields["biography"] = coach.biography;
      request.fields["roleId"] = coachRoleId;
      request.fields["categoryId"] = coach.categoryId;
      request.fields["nationalityId"] = coach.nationalityId ?? "";
      request.fields["clubId"] = clubId;
      request.fields["status"] = "true";
      request.fields["firstname"] = coach.firstname;
      request.fields["lastname"] = coach.lastname;
      request.fields["gender"] = coach.gender;
      request.fields["dateOfBirth"] = coach.dateOfBirth;
      request.fields["dateOfJoin"] = coach.dateOfJoin;
      request.fields["phone"] = coach.phone;

      if (coach.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", coach.file!.path),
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

  static Future<Map<String, dynamic>> editCoach({
    required String token,
    required Coach coach,
    required String clubId,
  }) async {
    try {
      final String url = "$baseUrl/user/${coach.uuid}";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      var request = http.MultipartRequest("PUT", uri);
      request.headers["Authorization"] = bearerToken;

      // request.fields["email"] = coach.email ?? "";
      // request.fields["password"] = coach.email ?? "";
      request.fields["address"] = coach.address;
      request.fields["biography"] = coach.biography;
      request.fields["roleId"] = coachRoleId;
      request.fields["categoryId"] = coach.categoryId;
      // request.fields["nationalityId"] = coach.nationalityId ?? "";
      request.fields["clubId"] = clubId;
      request.fields["status"] = "true";
      request.fields["firstname"] = coach.firstname;
      request.fields["lastname"] = coach.lastname;
      request.fields["gender"] = coach.gender;
      request.fields["dateOfBirth"] = coach.dateOfBirth;
      // request.fields["dateOfJoin"] = coach.dateOfJoin;
      request.fields["phone"] = coach.phone;

      if (coach.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", coach.file!.path),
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

  static Future<Map<String, Salary>> getSalary({
    required String userId,
    required String token,
  }) async {
    try {
      final String url = "$baseUrl/salary/admin/$userId";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body) as Map<String, dynamic>;
      final data = bodyResponse["data"]["paymentBill"] as Map<String, dynamic>;
      final result = data.map((key, item) {
        return MapEntry(key, Salary.fromJson(item));
      });
      return result;
    } catch (e) {
      return {};
    }
  }

  static Future<Map<String, dynamic>> updateSalary({
    required String token,
    required String uuid,
    File? uploadedFile,
  }) async {
    try {
      final String url = "$baseUrl/salary/$uuid";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";

      var request = http.MultipartRequest("PUT", uri);
      request.headers["Authorization"] = bearerToken;

      if (uploadedFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", uploadedFile.path),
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
