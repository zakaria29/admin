class Notification {
  final String uuid, userId, message, image, type, createdAt, updatedAt;
  final bool status;

  Notification({
    required this.uuid,
    required this.userId,
    required this.message,
    required this.image,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  factory Notification.fromJson(Map<String, dynamic> data) {
    return Notification(
      uuid: data["uuid"],
      userId: data["userId"],
      message: data["message"],
      image: data["image"],
      type: data["type"],
      createdAt: data["createdAt"],
      updatedAt: data["updatedAt"],
      status: data["status"],
    );
  }
}
