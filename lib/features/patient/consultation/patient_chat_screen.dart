import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/services/chat_room_service.dart';
import '../../chat/chat_screen.dart';

class PatientChatScreen
    extends StatelessWidget {
  const PatientChatScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final patientId =
        FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Konsultasi",
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection(
                  'appointments',
                )
                .where(
                  'patientId',
                  isEqualTo:
                      patientId,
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

          final appointments =
              snapshot.data!.docs;

          if (appointments.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada konsultasi",
              ),
            );
          }

          return ListView.builder(
            itemCount:
                appointments.length,
            itemBuilder:
                (context, index) {
              final data =
                  appointments[index];

              final status =
                  data['status'];

              return Card(
                margin:
                    const EdgeInsets.all(
                  10,
                ),
                child:
                    ListTile(
                  title: Text(
                    data[
                        'doctorName'],
                  ),
                  subtitle: Text(
                    "Status : $status",
                  ),
                  trailing:
                      status ==
                              'accepted'
                          ? ElevatedButton(
                              onPressed:
                                  () {
                                final roomId =
                                    ChatRoomService.createRoomId(
                                  patientId,
                                  data[
                                      'doctorId'],
                                );

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) =>
                                            ChatScreen(
                                      roomId:
                                          roomId,
                                      senderId:
                                          patientId,
                                      appointmentId:
                                          data['id'],
                                    ),
                                  ),
                                );
                              },
                              child:
                                  const Text(
                                "Chat",
                              ),
                            )
                          : status ==
                                  'completed'
                              ? const Text(
                                  "Selesai",
                                )
                              : const Text(
                                  "Menunggu",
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