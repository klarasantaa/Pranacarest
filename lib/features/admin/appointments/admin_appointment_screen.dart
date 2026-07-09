import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAppointmentScreen
    extends StatelessWidget {
  const AdminAppointmentScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Appointments",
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

          return ListView.builder(
            itemCount:
                docs.length,
            itemBuilder:
                (context,
                    index) {
              final data =
                  docs[index];

              return Card(
                child:
                    ListTile(
                  title: Text(
                    data[
                        'patientName'],
                  ),
                  subtitle:
                      Text(
                    "${data['doctorName']} • ${data['status']}",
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