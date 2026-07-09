import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/services/appointment_service.dart';
import '../../../core/services/payment_service.dart';
import '../../../core/services/chat_room_service.dart';
import '../../chat/chat_screen.dart';
import '../payment/payment_screen.dart';

class PatientAppointmentScreen
    extends StatelessWidget {
  const PatientAppointmentScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final service =
        AppointmentService();

    final uid =
        FirebaseAuth
            .instance
            .currentUser!
            .uid;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "My Appointments",
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            service
                .getPatientAppointments(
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

          final appointments =
              snapshot.data!.docs;

          if (appointments.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada appointment",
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

              Color color =
                  Colors.orange;

              if (data['status'] ==
                  'accepted') {
                color =
                    Colors.green;
              }

              if (data['status'] ==
                  'rejected') {
                color =
                    Colors.red;
              }

              if (data['status'] ==
                  'completed') {
                color =
                    Colors.blue;
              }

              return FutureBuilder<bool>(
                future:
                    PaymentService()
                        .isPaymentPaid(
                  data['id'],
                ),
                builder:
                    (context,
                        paymentSnapshot) {
                  final paid =
                      paymentSnapshot
                              .data ??
                          false;

                  return Card(
                    margin:
                        const EdgeInsets
                            .all(
                      10,
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsets
                              .all(
                        15,
                      ),
                      child:
                          Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                            data[
                                'doctorName'],
                            style:
                                const TextStyle(
                              fontSize:
                                  18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                          const SizedBox(
                            height:
                                10,
                          ),
                          Text(
                            "Tanggal : ${data['date']}",
                          ),
                          Text(
                            "Jam : ${data['time']}",
                          ),
                          const SizedBox(
                            height:
                                10,
                          ),
                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  12,
                              vertical:
                                  6,
                            ),
                            decoration:
                                BoxDecoration(
                              color:
                                  color.withValues(
                                alpha:
                                    0.15,
                              ),
                              borderRadius:
                                  BorderRadius.circular(
                                20,
                              ),
                            ),
                            child:
                                Text(
                              data[
                                  'status'],
                              style:
                                  TextStyle(
                                color:
                                    color,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height:
                                15,
                          ),

                          if (data[
                                  'status'] ==
                              'accepted' &&
                              !paid)
                            SizedBox(
                              width:
                                  double.infinity,
                              child:
                                  ElevatedButton(
                                child:
                                    const Text(
                                  "Bayar Sekarang",
                                ),
                                onPressed:
                                    () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) =>
                                              PaymentScreen(
                                        appointmentId:
                                            data['id'],
                                        doctorId:
                                            data['doctorId'],
                                        doctorName:
                                            data['doctorName'],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                          if (paid)
                            SizedBox(
                              width:
                                  double.infinity,
                              child:
                                  ElevatedButton(
                                child:
                                    const Text(
                                  "Buka Chat",
                                ),
                                onPressed:
                                    () {
                                  final roomId =
                                      ChatRoomService
                                          .createRoomId(
                                    uid,
                                    data['doctorId'],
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
                                            uid,
                                        appointmentId:
                                            data['id'],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}