import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/services/notification_service.dart';

class NotificationScreen
    extends StatelessWidget {
  const NotificationScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final uid =
        FirebaseAuth.instance
            .currentUser!
            .uid;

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
            NotificationService()
                .getNotifications(
          uid,
        ),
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
                      Icon(
                    data['isRead']
                        ? Icons.notifications
                        : Icons.notifications_active,
                    color: data['isRead']
                        ? Colors.grey
                        : Colors.red,
                  ),
                  title:
                      Text(
                    data['title'],
                  ),
                  subtitle:
                      Text(
                    data['message'],
                  ),
                  onTap:
                      () async {
                    await NotificationService()
                        .readNotification(
                      docs[index].id,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}