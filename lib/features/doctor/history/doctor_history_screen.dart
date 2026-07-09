import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DoctorHistoryScreen
    extends StatelessWidget {
  const DoctorHistoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final doctorId =
        FirebaseAuth.instance
            .currentUser!
            .uid;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Riwayat Pasien",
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
                  'doctorId',
                  isEqualTo:
                      doctorId,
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
                      Icons.person,
                    ),
                  ),
                  title:
                      Text(
                    data[
                        'patientName'],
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