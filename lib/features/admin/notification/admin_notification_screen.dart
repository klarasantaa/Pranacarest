import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminNotificationScreen
    extends StatelessWidget {
  const AdminNotificationScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Notifikasi",
        ),
      ),
      body:
          StreamBuilder<
              QuerySnapshot>(
        stream:
            FirebaseFirestore
                .instance
                .collection(
                  'notifications',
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
                "Belum ada notifikasi",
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
                child:
                    ListTile(
                  leading:
                      const Icon(
                    Icons.notifications,
                  ),
                  title:
                      Text(
                    data['title'],
                  ),
                  subtitle:
                      Text(
                    data['message'],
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