import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/services/consultation_service.dart';

class PatientConsultationHistoryScreen
    extends StatelessWidget {
  const PatientConsultationHistoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final uid =
        FirebaseAuth
            .instance
            .currentUser!
            .uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Riwayat Konsultasi",
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            ConsultationService()
                .getPatientConsultations(
          uid,
        ),
        builder:
            (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final consultations =
              snapshot.data!.docs;

          if (consultations.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada riwayat konsultasi",
              ),
            );
          }

          return ListView.builder(
            itemCount:
                consultations.length,
            itemBuilder:
                (context, index) {
              final data =
                  consultations[index];

              return Card(
                margin:
                    const EdgeInsets.all(
                  10,
                ),
                elevation: 3,
                child: Padding(
                  padding:
                      const EdgeInsets
                          .all(15),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        data[
                            'doctorName'],
                        style:
                            const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Tanggal : ${data['date']}",
                      ),
                      const Divider(),
                      const Text(
                        "Diagnosis",
                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                      Text(
                        data[
                            'diagnosis'],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        "Resep",
                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                      Text(
                        data[
                            'prescription'],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        "Catatan Dokter",
                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                      Text(
                        data['notes'],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}