import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> sendNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
  }) async {
    await firestore
        .collection('notifications')
        .add({
      'userId': userId,
      'title': title,
      'message': message,
      'type': type,
      'isRead': false,
      'createdAt':
          FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot>
      getNotifications(
    String userId,
  ) {
    return firestore
        .collection('notifications')
        .where(
          'userId',
          isEqualTo: userId,
        )
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots();
  }

  Future<void> readNotification(
    String id,
  ) async {
    await firestore
        .collection('notifications')
        .doc(id)
        .update({
      'isRead': true,
    });
  }
}