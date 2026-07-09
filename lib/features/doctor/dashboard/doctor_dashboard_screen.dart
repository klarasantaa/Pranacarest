import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/services/chat_room_service.dart';
import '../../chat/chat_screen.dart';
import '../history/doctor_history_screen.dart';
import '../profile/doctor_profile_screen.dart';

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({
    super.key,
  });

  @override
  State<DoctorDashboardScreen> createState() =>
      _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState
    extends State<DoctorDashboardScreen> {
  int currentIndex = 0;

  final pages = const [
    DoctorHomePage(),
    DoctorHistoryScreen(),
    DoctorProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class DoctorHomePage
    extends StatelessWidget {
  const DoctorHomePage({
    super.key,
  });

  Stream<int> countPatients(
    String doctorId,
  ) {
    return FirebaseFirestore.instance
        .collection('appointments')
        .where(
          'doctorId',
          isEqualTo: doctorId,
        )
        .snapshots()
        .map(
          (e) => e.docs.length,
        );
  }

  Stream<int> countCompleted(
    String doctorId,
  ) {
    return FirebaseFirestore.instance
        .collection('appointments')
        .where(
          'doctorId',
          isEqualTo: doctorId,
        )
        .where(
          'status',
          isEqualTo: 'completed',
        )
        .snapshots()
        .map(
          (e) => e.docs.length,
        );
  }

 Stream<double> countIncome(
  String doctorId,
) {
  return FirebaseFirestore.instance
      .collection('payments')
      .where(
        'doctorId',
        isEqualTo: doctorId,
      )
      .where(
        'status',
        isEqualTo: 'paid',
      )
      .snapshots()
      .map((snapshot) {
        double total = 0;

        for (var doc in snapshot.docs) {
          final data =
              doc.data()
                  as Map<String, dynamic>;

          total +=
              (data['amount'] as num)
                  .toDouble();
        }

        return total;
      });
}

  @override
  Widget build(
      BuildContext context) {
    final doctorId =
        FirebaseAuth.instance
            .currentUser!
            .uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dashboard Dokter",
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets
                    .all(15),
            child: Row(
              children: [
                Expanded(
                  child: _card(
                    "Pasien",
                    countPatients(
                      doctorId,
                    ),
                    Colors.blue,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: _card(
                    "Selesai",
                    countCompleted(
                      doctorId,
                    ),
                    Colors.green,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: _card(
                    "Pendapatan",
                    countIncome(
                      doctorId,
                    ),
                    Colors.orange,
                    isMoney: true,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding:
                EdgeInsets.all(
              15,
            ),
            child: Align(
              alignment:
                  Alignment
                      .centerLeft,
              child: Text(
                "Pasien Konsultasi",
                style:
                    TextStyle(
                  fontSize:
                      20,
                  fontWeight:
                      FontWeight
                          .bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<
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
                    snapshot
                        .data!
                        .docs;

                if (docs
                    .isEmpty) {
                  return const Center(
                    child: Text(
                      "Belum ada pasien",
                    ),
                  );
                }

                return ListView
                    .builder(
                  itemCount:
                      docs.length,
                  itemBuilder:
                      (context,
                          index) {
                    final data =
                        docs[index];

                    return Card(
                      margin:
                          const EdgeInsets.symmetric(
                        horizontal:
                            15,
                        vertical:
                            8,
                      ),
                      child:
                          Padding(
                        padding:
                            const EdgeInsets.all(
                          15,
                        ),
                        child:
                            Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              data[
                                  'patientName'],
                              style:
                                  const TextStyle(
                                fontSize:
                                    18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height:
                                  10,
                            ),
                            Text(
                              "Status : ${data['status']}",
                            ),
                            const SizedBox(
                              height:
                                  15,
                            ),

                            if (data[
                                    'status'] ==
                                'pending')
                              SizedBox(
                                width:
                                    double.infinity,
                                child:
                                    ElevatedButton(
                                  onPressed:
                                      () async {
                                    await FirebaseFirestore
                                        .instance
                                        .collection(
                                          'appointments',
                                        )
                                        .doc(
                                          data['id'],
                                        )
                                        .update({
                                      'status':
                                          'accepted',
                                    });
                                  },
                                  child:
                                      const Text(
                                    "Accept",
                                  ),
                                ),
                              ),

                            if (data[
                                    'status'] ==
                                'accepted')
                              SizedBox(
                                width:
                                    double.infinity,
                                child:
                                    ElevatedButton(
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
                                  child:
                                      const Text(
                                    "Buka Chat",
                                  ),
                                ),
                              ),

                            if (data[
                                    'status'] ==
                                'accepted')
                              const SizedBox(
                                height:
                                    10,
                              ),

                            if (data[
                                    'status'] ==
                                'accepted')
                              SizedBox(
                                width:
                                    double.infinity,
                                child:
                                    ElevatedButton(
                                  style:
                                      ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Colors.green,
                                  ),
                                  onPressed:
                                      () async {
                                    await FirebaseFirestore
                                        .instance
                                        .collection(
                                          'appointments',
                                        )
                                        .doc(
                                          data['id'],
                                        )
                                        .update({
                                      'status':
                                          'completed',
                                    });
                                  },
                                  child:
                                      const Text(
                                    "Selesaikan Konsultasi",
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(
  String title,
  Stream<num> stream,
  Color color, {
    bool isMoney = false,
  }) {
    return StreamBuilder<num>(
      stream: stream,
      builder:
          (context, snapshot) {
        final total =
    snapshot.data ?? 0.0;

        return Container(
          padding:
              const EdgeInsets.all(
            15,
          ),
          decoration:
              BoxDecoration(
            color: color,
            borderRadius:
                BorderRadius.circular(
              20,
            ),
          ),
          child: Column(
            children: [
              Text(
                isMoney
    ? "Rp ${total.toStringAsFixed(0)}"
    : "$total",
                style:
                    const TextStyle(
                  color:
                      Colors.white,
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                title,
                style:
                    const TextStyle(
                  color:
                      Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}