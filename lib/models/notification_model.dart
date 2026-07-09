class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String date;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.date,
    required this.isRead,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'date': date,
      'isRead': isRead,
    };
  }

  factory NotificationModel.fromMap(
      Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'],
      userId: map['userId'],
      title: map['title'],
      message: map['message'],
      date: map['date'],
      isRead: map['isRead'],
    );
  }
}