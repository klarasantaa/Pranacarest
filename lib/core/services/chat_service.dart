import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Stream<QuerySnapshot> getMessages(
      String roomId) {
    return firestore
        .collection('chats')
        .doc(roomId)
        .collection('messages')
        .orderBy(
          'time',
          descending: false,
        )
        .snapshots();
  }

  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String message,
  }) async {
    await firestore
        .collection('chats')
        .doc(roomId)
        .collection('messages')
        .add({
      'senderId': senderId,
      'message': message,
      'time':
          FieldValue.serverTimestamp(),
    });
  }
}