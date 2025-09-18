class Admin {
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
      categoryLevel;
  final int age;
  final bool status;

  Admin({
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
    required this.categoryLevel,
    required this.age,
    required this.status,
  });
}
