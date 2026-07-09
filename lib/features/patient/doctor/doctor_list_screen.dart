import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../payment/payment_screen.dart';

class DoctorListScreen extends StatelessWidget {
  const DoctorListScreen({super.key});

  Future<void> bookDoctor(
    BuildContext context,
    Map<String, dynamic> doctor,
  ) async {
    final user =
        FirebaseAuth.instance.currentUser!;

    final appointmentId =
        DateTime.now()
            .millisecondsSinceEpoch
            .toString();

    await FirebaseFirestore.instance
        .collection('appointments')
        .doc(appointmentId)
        .set({
      'id': appointmentId,
      'patientId': user.uid,
      'doctorId': doctor['uid'],
      'patientName':
          user.email ?? 'Patient',
      'doctorName':
          doctor['name'],
      'status': 'pending',
      'date':
          DateTime.now().toString(),
      'time':
          DateTime.now().toString(),
    });

    if (!context.mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          appointmentId:
              appointmentId,
          doctorId:
              doctor['uid'],
          doctorName:
              doctor['name'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Daftar Dokter",
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('users')
                .where(
                  'role',
                  isEqualTo:
                      'doctor',
                )
                .where(
                  'status',
                  isEqualTo:
                      'approved',
                )
                .snapshots(),
        builder:
            (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final doctors =
              snapshot.data!.docs;

          if (doctors.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada dokter",
              ),
            );
          }

          return ListView.builder(
            itemCount:
                doctors.length,
            itemBuilder:
                (context, index) {
              final doctor =
                  doctors[index];

              final data =
                  doctor.data()
                      as Map<String,
                          dynamic>;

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
                    data['name'] ??
                        '',
                  ),
                  subtitle:
                      Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        data['specialist'] ??
                            '-',
                      ),
                      Text(
                        "Rp ${data['consultationFee'] ?? '50000'}",
                      ),
                    ],
                  ),
                  trailing:
                      ElevatedButton(
                    onPressed:
                        () =>
                            bookDoctor(
                      context,
                      data,
                    ),
                    child:
                        const Text(
                      "Booking",
                    ),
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