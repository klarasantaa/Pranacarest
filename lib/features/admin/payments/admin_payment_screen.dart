import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPaymentScreen
    extends StatelessWidget {
  const AdminPaymentScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Payments",
        ),
      ),
      body:
          StreamBuilder<
              QuerySnapshot>(
        stream:
            FirebaseFirestore
                .instance
                .collection(
                  'payments',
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
                  title: Text(
                    "Rp ${data['amount']}",
                  ),
                  subtitle:
                      Text(
                    data[
                        'paymentMethod'],
                  ),
                  trailing:
                      Text(
                    data[
                        'status'],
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