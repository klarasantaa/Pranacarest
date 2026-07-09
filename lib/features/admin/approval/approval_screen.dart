import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/admin_service.dart';

class ApprovalScreen
    extends StatelessWidget {
  ApprovalScreen({super.key});

  final AdminService service =
      AdminService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Approval User"),
      ),
      body: StreamBuilder<
          QuerySnapshot>(
        stream:
            service.getPendingUsers(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final users =
              snapshot.data!.docs;

          if (users.isEmpty) {
            return const Center(
              child:
                  Text("Tidak ada approval"),
            );
          }

          return ListView.builder(
            itemCount: users.length,
            itemBuilder:
                (context, index) {
              final user =
                  users[index];

              return Card(
                margin:
                    const EdgeInsets.all(
                  10,
                ),
                child: ListTile(
                  title:
                      Text(user['name']),
                  subtitle: Text(
                    "${user['email']}\n${user['role']}",
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [

                      IconButton(
                        icon:
                            const Icon(
                          Icons.check,
                          color:
                              Colors.green,
                        ),
                        onPressed: () {
                          service
                              .approveUser(
                            user['uid'],
                          );
                        },
                      ),

                      IconButton(
                        icon:
                            const Icon(
                          Icons.close,
                          color:
                              Colors.red,
                        ),
                        onPressed: () {
                          service
                              .rejectUser(
                            user['uid'],
                          );
                        },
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