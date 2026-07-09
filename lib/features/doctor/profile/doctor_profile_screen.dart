import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DoctorProfileScreen
    extends StatelessWidget {
  const DoctorProfileScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profil Dokter",
        ),
      ),
      body:
          StreamBuilder<DocumentSnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('users')
                .doc(uid)
                .snapshots(),
        builder:
            (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.data!.exists ||
              snapshot.data!.data() ==
                  null) {
            return const Center(
              child: Text(
                "Data dokter tidak ditemukan",
              ),
            );
          }

          final data =
              snapshot.data!.data()
                  as Map<String, dynamic>;

          return ListView(
            padding:
                const EdgeInsets.all(
              20,
            ),
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  child: Icon(
                    Icons.person,
                    size: 50,
                  ),
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              _item(
                "Nama",
                data['name'] ?? '-',
              ),

              _item(
                "Email",
                data['email'] ?? '-',
              ),

              _item(
                "Nomor HP",
                data['phone'] ?? '-',
              ),

              _item(
                "Jenis Kelamin",
                data['gender'] ?? '-',
              ),

              _item(
                "Spesialis",
                data['specialist'] ?? '-',
              ),

              _item(
                "Nomor STR",
                data['strNumber'] ?? '-',
              ),

              _item(
                "Nomor SIP",
                data['sipNumber'] ?? '-',
              ),

              _item(
                "Rumah Sakit/Klinik",
                data['hospital'] ?? '-',
              ),

              _item(
                "Pengalaman",
                "${data['experience'] ?? '-'} Tahun",
              ),

              _item(
                "Pendidikan",
                data['education'] ?? '-',
              ),

              _item(
                "Alamat Praktik",
                data['practiceAddress'] ?? '-',
              ),

              _item(
                "Biaya Konsultasi",
                "Rp ${data['consultationFee'] ?? '-'}",
              ),

              _item(
                "Status",
                data['status'] ?? '-',
              ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                height: 50,
                child:
                    ElevatedButton.icon(
                  icon: const Icon(
                    Icons.logout,
                  ),
                  label:
                      const Text(
                    "Logout",
                  ),
                  onPressed:
                      () async {
                    await FirebaseAuth
                        .instance
                        .signOut();

                    if (context.mounted) {
                      Navigator.of(
                        context,
                      ).popUntil(
                        (route) =>
                            route.isFirst,
                      );
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _item(
    String title,
    String value,
  ) {
    return Card(
      margin:
          const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        title: Text(
          title,
        ),
        subtitle: Text(
          value,
        ),
      ),
    );
  }
}