class PaymentModel {
  final String id;
  final String appointmentId;
  final String patientId;
  final String doctorId;
  final double amount;
  final String status;
  final String paymentMethod;
  final String date;

  PaymentModel({
    required this.id,
    required this.appointmentId,
    required this.patientId,
    required this.doctorId,
    required this.amount,
    required this.status,
    required this.paymentMethod,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'appointmentId': appointmentId,
      'patientId': patientId,
      'doctorId': doctorId,
      'amount': amount,
      'status': status,
      'paymentMethod': paymentMethod,
      'date': date,
    };
  }

  factory PaymentModel.fromMap(
      Map<String, dynamic> map) {
    return PaymentModel(
      id: map['id'],
      appointmentId:
          map['appointmentId'],
      patientId:
          map['patientId'],
      doctorId:
          map['doctorId'],
      amount:
          (map['amount'] as num)
              .toDouble(),
      status:
          map['status'],
      paymentMethod:
          map['paymentMethod'],
      date:
          map['date'],
    );
  }
}