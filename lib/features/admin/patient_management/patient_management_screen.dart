import 'package:flutter/material.dart';

class PatientManagementScreen
    extends StatelessWidget {
  const PatientManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text(
        "Patient Management",
      )),
      body: const Center(
        child: Text(
          "Patient Management",
        ),
      ),
    );
  }
}