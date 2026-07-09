import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth auth =
      FirebaseAuth.instance;

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    required String role,

    String? phone,
    String? gender,
    String? specialist,
    String? strNumber,
    String? sipNumber,
    String? hospital,
    String? experience,
    String? education,
    String? practiceAddress,
    String? consultationFee,
    String? photoUrl,
  }) async {
    try {
      final credential =
          await auth
              .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid =
          credential.user!.uid;

      await firestore
          .collection('users')
          .doc(uid)
          .set({
        'uid': uid,
        'name': name,
        'email': email,
        'role': role,
        'status': 'pending',

        'phone': phone ?? '',
        'gender': gender ?? '',
        'specialist':
            specialist ?? '',
        'strNumber':
            strNumber ?? '',
        'sipNumber':
            sipNumber ?? '',
        'hospital':
            hospital ?? '',
        'experience':
            experience ?? '',
        'education':
            education ?? '',
        'practiceAddress':
            practiceAddress ?? '',
        'consultationFee':
            consultationFee ?? '',
        'photoUrl':
            photoUrl ?? '',
      });

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await auth
              .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid =
          credential.user!.uid;

      final user =
          await firestore
              .collection('users')
              .doc(uid)
              .get();

      final status =
          user.data()?['status'];

      if (status != 'approved') {
        await auth.signOut();
        return 'Akun belum disetujui admin';
      }

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<Map<String, dynamic>?>
      getCurrentUser() async {
    final user =
        auth.currentUser;

    if (user == null) {
      return null;
    }

    final doc =
        await firestore
            .collection('users')
            .doc(user.uid)
            .get();

    return doc.data();
  }
}