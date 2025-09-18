class Nationality {
  final String uuid, name, symbol;
  final int id;

  Nationality({
    required this.id,
    required this.uuid,
    required this.name,
    required this.symbol,
  });

  factory Nationality.fromJson(Map<String, dynamic> data) {
    return Nationality(
      id: data["id"],
      uuid: data["uuid"],
      name: data["name"],
      symbol: data["symbol"],
    );
  }
}
