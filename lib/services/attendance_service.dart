import 'dart:convert';
import 'dart:io';

import 'package:admin/models/attendance_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class AttendanceService {
  static String formatDateTime(DateTime dateTime) {
    return "${dateTime.year}-${_twoDigits(dateTime.month)}-${_twoDigits(dateTime.day)} "
        "${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}:${_twoDigits(dateTime.second)}";
  }

  /// Helper function to add leading zero if needed
  static String _twoDigits(int n) {
    return n.toString().padLeft(
      2,
      '0',
    ); // Ensures two-digit format (e.g., 01, 09)
  }

  static Future<Map<String, List<Attendance>>> getMyAttendance(
    String userId,
    String token,
  ) async {
    try {
      final String url = "$baseUrl/attendance/user/$userId";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;

      if (success) {
        final data =
            bodyResponse["data"]["Attendances"] as Map<String, dynamic>;
        Map<String, List<Attendance>> result = data.map((key, items) {
          List<Attendance> attendances =
              (items as List).map((item) => Attendance.fromJson(item)).toList();
          return MapEntry(key, attendances);
        });
        return result;
      }
      return {};
    } catch (e) {
      return {};
    }
  }

  static Future<String> getCurrentAttendance(
    String userId,
    String token,
  ) async {
    try {
      final String url = "$baseUrl/attendance/today/$userId";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;
      if (success) {
        bool status = bodyResponse["data"]["status"] as bool;
        if (status) {
          return "Masuk";
        } else {
          return "Izin";
        }
      }
      return "Belum Presensi";
    } catch (e) {
      return "Belum Presensi";
    }
  }

  static Future<Map<String, dynamic>> saveAttendance(
    String userId,
    String token,
    File? uploadFile,
    String status,
    String location,
  ) async {
    try {
      final String url =
          "$baseUrl/attendance/${status == "Izin" ? "izin" : ""}";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      var request = http.MultipartRequest("POST", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["userId"] = userId;
      request.fields["status"] = "true";
      request.fields["address"] = location;
      request.fields["time"] = formatDateTime(DateTime.now());
      if (uploadFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "file",
            uploadFile.path,
            filename: uploadFile.path.split("/").last,
          ),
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
}
