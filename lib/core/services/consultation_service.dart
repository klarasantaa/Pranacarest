import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/consultation_model.dart';

class ConsultationService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> createConsultation(
    ConsultationModel consultation,
  ) async {
    await firestore
        .collection('consultations')
        .doc(consultation.id)
        .set(
          consultation.toMap(),
        );
  }

  Stream<QuerySnapshot>
      getPatientConsultations(
    String patientId,
  ) {
    return firestore
        .collection('consultations')
        .where(
          'patientId',
          isEqualTo: patientId,
        )
        .orderBy(
          'date',
          descending: true,
        )
        .snapshots();
  }

  Stream<QuerySnapshot>
      getDoctorConsultations(
    String doctorId,
  ) {
    return firestore
        .collection('consultations')
        .where(
          'doctorId',
          isEqualTo: doctorId,
        )
        .orderBy(
          'date',
          descending: true,
        )
        .snapshots();
  }

  Future<void> deleteConsultation(
    String id,
  ) async {
    await firestore
        .collection('consultations')
        .doc(id)
        .delete();
  }
}