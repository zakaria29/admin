import 'dart:convert';
import 'package:admin/models/training_model.dart';
import 'package:admin/utils/global.dart';
import 'package:http/http.dart' as http;

class ScheduleService {
  static Future<Map<String, List<Training>>> getCoachDetail(
    String clubId,
    String categoryId,
    String token,
  ) async {
    try {
      final String url =
          "$baseUrl/schedule/club/level?clubId=$clubId&categoryId=$categoryId";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.get(
        uri,
        headers: {"Authorization": bearerToken},
      );
      final bodyResponse = jsonDecode(response.body);
      bool success = bodyResponse["success"] as bool;

      if (success) {
        final data = bodyResponse["data"]["schedules"] as Map<String, dynamic>;
        Map<String, List<Training>> result = data.map((key, items) {
          List<Training> trainings =
              (items as List).map((item) => Training.fromJson(item)).toList();
          return MapEntry(key, trainings);
        });
        return result;
      }
      return {};
    } catch (e) {
      return {};
    }
  }

  static Future<Map<String, dynamic>> dropSchedule(
    String uuid,
    String token,
  ) async {
    try {
      final String url = "$baseUrl/schedule/$uuid";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      final response = await http.delete(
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

  static Future<Map<String, dynamic>> addSchedule({
    required Training schedule,
    required String clubId,
    required String categoryId,
    required String token,
    required String coachId,
  }) async {
    try {
      final String url = "$baseUrl/schedule";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      var request = http.MultipartRequest("POST", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["name"] = schedule.name;
      request.fields["description"] = schedule.description;
      request.fields["repitisi"] = schedule.repitisi;
      request.fields["typeExercise"] = schedule.typeExercise;
      request.fields["type"] = schedule.type;
      request.fields["intensity"] = schedule.intensity;
      request.fields["coachId"] = coachId;
      request.fields["totalPlayers"] = schedule.totalPlayers;
      request.fields["training_schedule"] = schedule.training_schedule;
      request.fields["duration"] = schedule.duration;
      request.fields["address"] = schedule.address;
      request.fields["clubId"] = clubId;
      request.fields["categoryId"] = categoryId;
      request.fields["executionTime"] = schedule.executionTime;

      if (schedule.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", schedule.file!.path),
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

  static Future<Map<String, dynamic>> editSchedule({
    required Training schedule,
    required String clubId,
    required String categoryId,
    required String token,
    required String coachId,
  }) async {
    try {
      final String url = "$baseUrl/schedule/${schedule.uuid}";
      final Uri uri = Uri.parse(url);
      final String bearerToken = "Bearer $token";
      var request = http.MultipartRequest("PUT", uri);
      request.headers["Authorization"] = bearerToken;

      request.fields["name"] = schedule.name;
      request.fields["description"] = schedule.description;
      request.fields["repitisi"] = schedule.repitisi;
      request.fields["typeExercise"] = schedule.typeExercise;
      request.fields["type"] = schedule.type;
      request.fields["intensity"] = schedule.intensity;
      request.fields["coachId"] = coachId;
      request.fields["totalPlayers"] = schedule.totalPlayers;
      request.fields["training_schedule"] = schedule.training_schedule;
      request.fields["duration"] = schedule.duration;
      request.fields["address"] = schedule.address;
      request.fields["clubId"] = clubId;
      request.fields["categoryId"] = categoryId;
      request.fields["executionTime"] = schedule.executionTime;

      if (schedule.file != null) {
        request.files.add(
          await http.MultipartFile.fromPath("file", schedule.file!.path),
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
