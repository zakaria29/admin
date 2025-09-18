class Category {
  final int id;
  final String uuid, categori, level;

  Category({
    required this.id,
    required this.uuid,
    required this.categori,
    required this.level,
  });

  factory Category.fromJson(Map<String, dynamic> data) {
    return Category(
      id: data["id"],
      uuid: data["uuid"],
      categori: data["categori"],
      level: data["level"],
    );
  }
}
