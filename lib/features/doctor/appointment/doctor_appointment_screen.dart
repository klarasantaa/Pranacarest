import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/services/appointment_service.dart';
import '../../../core/services/payment_service.dart';
import '../../../core/services/chat_room_service.dart';
import '../../chat/chat_screen.dart';

class DoctorAppointmentScreen extends StatelessWidget {
  final String doctorId;

  const DoctorAppointmentScreen({
    super.key,
    required this.doctorId,
  });

  @override
  Widget build(BuildContext context) {
    final service =
        AppointmentService();

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Appointments",
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            service
                .getDoctorAppointments(
          doctorId,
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
                        const EdgeInsets.all(
                      10,
                    ),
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
                                'patientName'],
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
                            height: 10,
                          ),
                          Text(
                            "Tanggal : ${data['date']}",
                          ),
                          Text(
                            "Jam : ${data['time']}",
                          ),
                          Text(
                            "Status : ${data['status']}",
                          ),

                          const SizedBox(
                            height: 15,
                          ),

                          if (data[
                                  'status'] ==
                              'pending')
                            Row(
                              children: [
                                Expanded(
                                  child:
                                      ElevatedButton(
                                    onPressed:
                                        () async {
                                      await service
                                          .updateStatus(
                                        data[
                                            'id'],
                                        'accepted',
                                      );
                                    },
                                    child:
                                        const Text(
                                      "Terima",
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width:
                                      10,
                                ),
                                Expanded(
                                  child:
                                      ElevatedButton(
                                    style:
                                        ElevatedButton.styleFrom(
                                      backgroundColor:
                                          Colors.red,
                                    ),
                                    onPressed:
                                        () async {
                                      await service
                                          .updateStatus(
                                        data[
                                            'id'],
                                        'rejected',
                                      );
                                    },
                                    child:
                                        const Text(
                                      "Tolak",
                                    ),
                                  ),
                                ),
                              ],
                            ),

                          if (data[
                                      'status'] ==
                                  'accepted' &&
                              !paid)
                            Container(
                              width:
                                  double.infinity,
                              padding:
                                  const EdgeInsets
                                      .all(
                                12,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: Colors
                                    .orange
                                    .shade100,
                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),
                              ),
                              child:
                                  const Text(
                                "Menunggu pembayaran pasien",
                                textAlign:
                                    TextAlign
                                        .center,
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
                                    data[
                                        'patientId'],
                                    doctorId,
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
                                            doctorId,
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