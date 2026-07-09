import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AllUsersScreen extends StatelessWidget {
  final String role;

  const AllUsersScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          role == 'doctor'
              ? 'Daftar Dokter'
              : 'Daftar Pasien',
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore
            .instance
            .collection('users')
            .where(
              'role',
              isEqualTo: role,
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

          final docs =
              snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "Data kosong",
              ),
            );
          }

          return ListView.builder(
            itemCount:
                docs.length,
            itemBuilder:
                (context, index) {
              final data =
                  docs[index];

              return Card(
                margin:
                    const EdgeInsets
                        .all(10),
                child: ListTile(
                  leading:
                      const CircleAvatar(
                    child: Icon(
                      Icons.person,
                    ),
                  ),
                  title: Text(
                    data['name'],
                  ),
                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        data['email'],
                      ),
                      Text(
                        "Status : ${data['status']}",
                      ),
                    ],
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