import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/services/appointment_service.dart';
import '../../../models/appointment_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class BookingScreen extends StatefulWidget {
  final String doctorId;
  final String doctorName;

  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {
  final service = AppointmentService();

  final dateController =
      TextEditingController();

  final timeController =
      TextEditingController();

  bool loading = false;

  Future<void> saveBooking() async {
  if (dateController.text.isEmpty ||
      timeController.text.isEmpty) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
            Text("Isi tanggal dan jam"),
      ),
    );
    return;
  }

  setState(() {
    loading = true;
  });

  final user =
      FirebaseAuth.instance.currentUser!;

  final patientDoc =
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

  final patientName =
      patientDoc.data()?['name'] ??
          'Patient';

  final appointment =
      AppointmentModel(
    id: DateTime.now()
        .millisecondsSinceEpoch
        .toString(),
    patientId: user.uid,
    doctorId: widget.doctorId,
    patientName: patientName,
    doctorName: widget.doctorName,
    date: dateController.text,
    time: timeController.text,
    status: 'pending',
  );

  await service.createAppointment(
    appointment,
  );

  if (!mounted) return;

  setState(() {
    loading = false;
  });

  ScaffoldMessenger.of(context)
      .showSnackBar(
    const SnackBar(
      content:
          Text("Booking berhasil"),
    ),
  );

  Navigator.pop(context);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Booking"),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller:
                  dateController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Tanggal",
                hintText:
                    "20-06-2026",
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller:
                  timeController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Jam",
                hintText:
                    "14:00",
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  ElevatedButton(
                onPressed:
                    loading
                        ? null
                        : saveBooking,
                child:
                    loading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Book Appointment",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}