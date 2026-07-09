import 'package:flutter/material.dart';

class ConsultationManagementScreen
    extends StatelessWidget {
  const ConsultationManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Consultation Management",
        ),
      ),
      body: const Center(
        child: Text(
          "Consultation Management",
        ),
      ),
    );
  }
}