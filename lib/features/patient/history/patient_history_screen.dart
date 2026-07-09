import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PatientHistoryScreen
    extends StatelessWidget {
  const PatientHistoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final patientId =
        FirebaseAuth.instance
            .currentUser!
            .uid;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Riwayat Konsultasi",
        ),
      ),
      body:
          StreamBuilder<
              QuerySnapshot>(
        stream:
            FirebaseFirestore
                .instance
                .collection(
                  'appointments',
                )
                .where(
                  'patientId',
                  isEqualTo:
                      patientId,
                )
                .where(
                  'status',
                  isEqualTo:
                      'completed',
                )
                .snapshots(),
        builder:
            (context,
                snapshot) {
          if (!snapshot
              .hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final docs =
              snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada riwayat",
              ),
            );
          }

          return ListView.builder(
            itemCount:
                docs.length,
            itemBuilder:
                (context,
                    index) {
              final data =
                  docs[index];

              return Card(
                margin:
                    const EdgeInsets.all(
                  10,
                ),
                child:
                    ListTile(
                  leading:
                      const CircleAvatar(
                    child: Icon(
                      Icons.history,
                    ),
                  ),
                  title:
                      Text(
                    data[
                        'doctorName'],
                  ),
                  subtitle:
                      Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        "Tanggal : ${data['date']}",
                      ),
                      Text(
                        "Jam : ${data['time']}",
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