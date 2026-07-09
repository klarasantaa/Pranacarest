import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/appointment_model.dart';

class AppointmentService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> createAppointment(
    AppointmentModel appointment,
  ) async {
    await firestore
        .collection('appointments')
        .doc(appointment.id)
        .set(
          appointment.toMap(),
        );
  }

  Stream<QuerySnapshot>
      getPatientAppointments(
    String patientId,
  ) {
    return firestore
        .collection('appointments')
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
      getDoctorAppointments(
    String doctorId,
  ) {
    return firestore
        .collection('appointments')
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

  Future<void> updateStatus(
    String appointmentId,
    String status,
  ) async {
    await firestore
        .collection('appointments')
        .doc(appointmentId)
        .update({
      'status': status,
    });
  }
}