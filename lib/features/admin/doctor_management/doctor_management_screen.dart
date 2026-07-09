import 'package:flutter/material.dart';

class DoctorManagementScreen
    extends StatelessWidget {
  const DoctorManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Doctor Management"),
      ),
      body: const Center(
        child: Text(
          "Doctor Management",
        ),
      ),
    );
  }
}