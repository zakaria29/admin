import 'dart:io';

class Training {
  final String uuid,
      name,
      description,
      repitisi,
      typeExercise,
      type,
      image,
      duration,
      address,
      totalPlayers,
      coach,
      intensity,
      createAt,
      updateAt,
      executionTime,
      // ignore: non_constant_identifier_names
      training_schedule,
      club;
  final File? file;
  Training({
    required this.name,
    required this.description,
    required this.repitisi,
    required this.duration,
    required this.address,
    required this.totalPlayers,
    required this.coach,
    required this.intensity,
    required this.typeExercise,
    required this.type,
    required this.club,
    required this.image,
    required this.createAt,
    required this.updateAt,
    required this.executionTime,
    // ignore: non_constant_identifier_names
    required this.training_schedule,
    required this.uuid,
    this.file,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "description": description,
      "repitisi": repitisi,
      "duration": duration,
      "address": address,
      "totalPlayers": totalPlayers,
      "coach": coach,
      "intensity": intensity,
      "typeExercise": typeExercise,
      "type": type,
      "club": club,
      "image": image,
      "createAt": createAt,
      "updateAt": updateAt,
      "training_schedule": training_schedule,
      "executionTime": executionTime,
      "uuid": uuid,
    };
  }

  factory Training.fromJson(Map<dynamic, dynamic> data) {
    return Training(
      name: data["name"],
      description: data["description"],
      repitisi: data["repitisi"],
      duration: data["duration"],
      address: data["address"],
      totalPlayers: data["totalPlayers"],
      coach: data["coach"],
      intensity: data["intensity"],
      typeExercise: data["typeExercise"],
      type: data["type"],
      club: data["club"],
      image: data["image"],
      createAt: data["createAt"],
      updateAt: data["updateAt"],
      training_schedule: data["training_schedule"],
      executionTime: data["executionTime"],
      uuid: data["uuid"],
    );
  }
}
