class Attendance {
  final String uuid, userId, address, evidence, time, image;
  final bool status;

  Attendance({
    required this.uuid,
    required this.userId,
    required this.address,
    required this.evidence,
    required this.time,
    required this.image,
    required this.status,
  });

  factory Attendance.fromJson(Map<dynamic, dynamic> data) {
    return Attendance(
      uuid: data["uuid"],
      userId: data["userId"],
      address: data["address"],
      evidence: data["evidence"],
      time: data["time"],
      image: data["image"],
      status: data["status"],
    );
  }
}
