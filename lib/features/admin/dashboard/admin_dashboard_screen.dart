import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../approval/approval_screen.dart';
import '../users/all_users_screen.dart';
import '../appointments/admin_appointment_screen.dart';
import '../payments/admin_payment_screen.dart';
import '../chat/admin_chat_screen.dart';
import '../notification/admin_notification_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({
    super.key,
  });

  Stream<int> countAll(
    String collection,
  ) {
    return FirebaseFirestore.instance
        .collection(collection)
        .snapshots()
        .map(
          (event) =>
              event.docs.length,
        );
  }

  Stream<int> countUsersByRole(
    String role,
  ) {
    return FirebaseFirestore.instance
        .collection('users')
        .where(
          'role',
          isEqualTo: role,
        )
        .snapshots()
        .map(
          (event) =>
              event.docs.length,
        );
  }

  Stream<int> countPending() {
    return FirebaseFirestore.instance
        .collection('users')
        .where(
          'status',
          isEqualTo: 'pending',
        )
        .snapshots()
        .map(
          (event) =>
              event.docs.length,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7FB),
      appBar: AppBar(
        title:
            const Text(
          "PranaCare Admin",
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(
          20,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _statCard(
                    context: context,
                    title: "Dokter",
                    stream:
                        countUsersByRole(
                      'doctor',
                    ),
                    color:
                        Colors.blue,
                    icon:
                        Icons.medical_services,
                    page:
                        const AllUsersScreen(
                      role: 'doctor',
                    ),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: _statCard(
                    context: context,
                    title: "Pasien",
                    stream:
                        countUsersByRole(
                      'patient',
                    ),
                    color:
                        Colors.green,
                    icon:
                        Icons.people,
                    page:
                        const AllUsersScreen(
                      role: 'patient',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    context: context,
                    title:
                        "Booking",
                    stream:
                        countAll(
                      'appointments',
                    ),
                    color:
                        Colors.orange,
                    icon:
                        Icons.calendar_month,
                    page:
                        const AdminAppointmentScreen(),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: _statCard(
                    context: context,
                    title:
                        "Konsultasi",
                    stream:
                        countAll(
                      'chats',
                    ),
                    color:
                        Colors.purple,
                    icon:
                        Icons.chat,
                    page:
                        const AdminChatScreen(),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    context: context,
                    title:
                        "Pending",
                    stream:
                        countPending(),
                    color:
                        Colors.red,
                    icon:
                        Icons.pending,
                    page:
                         ApprovalScreen(),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: _statCard(
                    context: context,
                    title:
                        "Notifikasi",
                    stream:
                        countAll(
                      'notifications',
                    ),
                    color:
                        Colors.teal,
                    icon:
                        Icons.notifications,
                    page:
                        const AdminNotificationScreen(),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),

            SizedBox(
              width:
                  double.infinity,
              child: _statCard(
                context: context,
                title:
                    "Pembayaran",
                stream:
                    countAll(
                  'payments',
                ),
                color:
                    Colors.indigo,
                icon:
                    Icons.payments,
                page:
                    const AdminPaymentScreen(),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            Container(
              width:
                  double.infinity,
              padding:
                  const EdgeInsets
                      .all(20),
              decoration:
                  BoxDecoration(
                color:
                    Colors.white,
                borderRadius:
                    BorderRadius
                        .circular(
                  20,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors
                        .black
                        .withValues(
                      alpha: 0.05,
                    ),
                    blurRadius:
                        10,
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.analytics,
                    size: 60,
                    color:
                        Colors.blue,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Dashboard Monitoring",
                    style:
                        TextStyle(
                      fontSize:
                          22,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Admin dapat memantau seluruh aktivitas pengguna, booking, pembayaran dan konsultasi secara realtime.",
                    textAlign:
                        TextAlign
                            .center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required BuildContext context,
    required String title,
    required Stream<int> stream,
    required Color color,
    required IconData icon,
    required Widget page,
  }) {
    return StreamBuilder<int>(
      stream: stream,
      builder:
          (context, snapshot) {
        final total =
            snapshot.data ?? 0;

        return InkWell(
          borderRadius:
              BorderRadius.circular(
            25,
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => page,
              ),
            );
          },
          child: Container(
            height: 170,
            padding:
                const EdgeInsets.all(
              20,
            ),
            decoration:
                BoxDecoration(
              color: color,
              borderRadius:
                  BorderRadius
                      .circular(
                25,
              ),
            ),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,
              children: [
                Icon(
                  icon,
                  color:
                      Colors.white,
                  size: 40,
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  "$total",
                  style:
                      const TextStyle(
                    fontSize: 35,
                    color:
                        Colors.white,
                    fontWeight:
                        FontWeight
                            .bold,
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
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}