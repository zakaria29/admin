import 'dart:io';

class Coach {
  final String uuid,
      firstname,
      lastname,
      phone,
      gender,
      dateOfJoin,
      address,
      biography,
      image,
      role,
      dateOfBirth,
      club,
      category,
      categoryId,
      categoryLevel;
  final int age;
  final bool status;
  final String? email, password, nationalityId;
  final File? file;

  Coach({
    required this.uuid,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.gender,
    required this.dateOfJoin,
    required this.address,
    required this.biography,
    required this.image,
    required this.role,
    required this.club,
    required this.dateOfBirth,
    required this.category,
    required this.categoryId,
    required this.categoryLevel,
    required this.age,
    required this.status,
    this.email,
    this.password,
    this.file,
    this.nationalityId,
  });

  factory Coach.fromJson(Map<String, dynamic> data) {
    return Coach(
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
      club: data["club"],
      dateOfBirth: data["dateOfBirth"],
      category: data["category"],
      categoryLevel: data["categoryLevel"],
      age: data["age"],
      status: data["status"],
      categoryId: data["categoryId"],
    );
  }
}
