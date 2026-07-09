class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String patientName;
  final String doctorName;
  final String date;
  final String time;
  final String status;

  AppointmentModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.patientName,
    required this.doctorName,
    required this.date,
    required this.time,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'patientName': patientName,
      'doctorName': doctorName,
      'date': date,
      'time': time,
      'status': status,
    };
  }

  factory AppointmentModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return AppointmentModel(
      id: map['id'],
      patientId: map['patientId'],
      doctorId: map['doctorId'],
      patientName: map['patientName'],
      doctorName: map['doctorName'],
      date: map['date'],
      time: map['time'],
      status: map['status'],
    );
  }
}