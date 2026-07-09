import 'package:cloud_firestore/cloud_firestore.dart';

class AdminService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Stream<QuerySnapshot> getPendingUsers() {
    return firestore
        .collection('users')
        .where(
          'status',
          isEqualTo: 'pending',
        )
        .snapshots();
  }

  Future<void> approveUser(
      String uid) async {
    await firestore
        .collection('users')
        .doc(uid)
        .update({
      'status': 'approved',
    });
  }

  Future<void> rejectUser(
      String uid) async {
    await firestore
        .collection('users')
        .doc(uid)
        .update({
      'status': 'rejected',
    });
  }
}