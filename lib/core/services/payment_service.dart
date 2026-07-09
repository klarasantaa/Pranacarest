import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/payment_model.dart';

class PaymentService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> createPayment(
    PaymentModel payment,
  ) async {
    await firestore
        .collection('payments')
        .doc(payment.id)
        .set(
          payment.toMap(),
        );
  }

  Stream<QuerySnapshot>
      getPatientPayments(
    String patientId,
  ) {
    return firestore
        .collection('payments')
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
      getDoctorPayments(
    String doctorId,
  ) {
    return firestore
        .collection('payments')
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
    String paymentId,
    String status,
  ) async {
    await firestore
        .collection('payments')
        .doc(paymentId)
        .update({
      'status': status,
    });
  }

  Future<bool> isPaymentPaid(
    String appointmentId,
  ) async {
    final result =
        await firestore
            .collection('payments')
            .where(
              'appointmentId',
              isEqualTo:
                  appointmentId,
            )
            .where(
              'status',
              isEqualTo: 'paid',
            )
            .get();

    return result.docs.isNotEmpty;
  }
}