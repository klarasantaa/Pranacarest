class ConsultationModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String patientName;
  final String doctorName;
  final String diagnosis;
  final String prescription;
  final String notes;
  final String date;

  ConsultationModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.patientName,
    required this.doctorName,
    required this.diagnosis,
    required this.prescription,
    required this.notes,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'patientName': patientName,
      'doctorName': doctorName,
      'diagnosis': diagnosis,
      'prescription': prescription,
      'notes': notes,
      'date': date,
    };
  }

  factory ConsultationModel.fromMap(
      Map<String, dynamic> map) {
    return ConsultationModel(
      id: map['id'],
      patientId: map['patientId'],
      doctorId: map['doctorId'],
      patientName: map['patientName'],
      doctorName: map['doctorName'],
      diagnosis: map['diagnosis'],
      prescription: map['prescription'],
      notes: map['notes'],
      date: map['date'],
    );
  }
}