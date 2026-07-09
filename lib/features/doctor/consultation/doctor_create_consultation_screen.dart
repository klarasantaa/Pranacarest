import 'package:flutter/material.dart';
import '../../../core/services/consultation_service.dart';
import '../../../models/consultation_model.dart';

class DoctorCreateConsultationScreen
    extends StatefulWidget {
  final String patientId;
  final String doctorId;
  final String patientName;
  final String doctorName;

  const DoctorCreateConsultationScreen({
    super.key,
    required this.patientId,
    required this.doctorId,
    required this.patientName,
    required this.doctorName,
  });

  @override
  State<DoctorCreateConsultationScreen>
      createState() =>
          _DoctorCreateConsultationScreenState();
}

class _DoctorCreateConsultationScreenState
    extends State<
        DoctorCreateConsultationScreen> {
  final diagnosisController =
      TextEditingController();

  final prescriptionController =
      TextEditingController();

  final notesController =
      TextEditingController();

  bool loading = false;

  Future<void> save() async {
    if (diagnosisController.text.isEmpty ||
        prescriptionController.text.isEmpty) {
      return;
    }

    setState(() {
      loading = true;
    });

    final consultation =
        ConsultationModel(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      patientId: widget.patientId,
      doctorId: widget.doctorId,
      patientName: widget.patientName,
      doctorName: widget.doctorName,
      diagnosis:
          diagnosisController.text,
      prescription:
          prescriptionController.text,
      notes: notesController.text,
      date:
          DateTime.now().toString(),
    );

    await ConsultationService()
        .createConsultation(
      consultation,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Konsultasi berhasil disimpan",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Hasil Konsultasi",
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller:
                  diagnosisController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    "Diagnosis",
                border:
                    OutlineInputBorder(),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            TextField(
              controller:
                  prescriptionController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    "Resep",
                border:
                    OutlineInputBorder(),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            TextField(
              controller:
                  notesController,
              maxLines: 4,
              decoration:
                  const InputDecoration(
                labelText:
                    "Catatan Dokter",
                border:
                    OutlineInputBorder(),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            SizedBox(
              height: 50,
              child:
                  ElevatedButton(
                onPressed:
                    loading
                        ? null
                        : save,
                child:
                    loading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Simpan",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}