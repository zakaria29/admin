import 'dart:io';

class Player {
  final String uuid,
      firstname,
      lastname,
      phone,
      gender,
      appearance,
      dateOfBirth,
      goalsScore,
      dateOfJoin,
      address,
      biography,
      image,
      role,
      position,
      positionSymbol,
      nationality,
      nationalitySymbol,
      category,
      club,
      categoryId,
      categoryLevel;
  final int age;
  final bool status;
  final String? email, password, jerseyNumber, positionId, nationalityId;
  final File? file;

  Player({
    required this.uuid,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.gender,
    required this.appearance,
    required this.goalsScore,
    required this.dateOfJoin,
    required this.address,
    required this.biography,
    required this.image,
    required this.role,
    required this.position,
    required this.positionSymbol,
    required this.nationality,
    required this.nationalitySymbol,
    required this.category,
    required this.age,
    required this.status,
    required this.categoryId,
    required this.categoryLevel,
    required this.club,
    required this.dateOfBirth,
    this.email,
    this.password,
    this.jerseyNumber,
    this.file,
    this.positionId,
    this.nationalityId,
  });

  factory Player.fromJson(Map<String, dynamic> data) {
    return Player(
      uuid: data["uuid"],
      firstname: data["firstname"],
      lastname: data["lastname"],
      phone: data["phone"],
      gender: data["gender"],
      appearance: data["appearance"],
      goalsScore: data["goalsScore"],
      dateOfJoin: data["dateOfJoin"],
      address: data["address"],
      biography: data["biography"],
      image: data["image"],
      role: data["role"],
      position: data["position"],
      positionSymbol: data["positionSymbol"],
      nationality: data["nationality"],
      nationalitySymbol: data["nationalitySymbol"],
      category: data["category"],
      age: data["age"] is int ? data["age"] : 0,
      status: data["status"],
      categoryId: data["categoryId"],
      categoryLevel: data["categoryLevel"],
      club: data["club"],
      dateOfBirth: data["dateOfBirth"],
    );
  }
}

class PlayerPosition {
  final String uuid, name, symbol, group;

  PlayerPosition({
    required this.uuid,
    required this.name,
    required this.symbol,
    required this.group,
  });

  factory PlayerPosition.fromJson(Map<String, dynamic> data) {
    return PlayerPosition(
      uuid: data["uuid"],
      name: data["name"],
      symbol: data["symbol"],
      group: data["group"],
    );
  }
}
