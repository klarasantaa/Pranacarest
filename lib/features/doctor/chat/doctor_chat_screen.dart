import 'package:flutter/material.dart';

class DoctorChatScreen
    extends StatelessWidget {
  const DoctorChatScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Pilih pasien dari daftar appointment untuk membuka chat',
        ),
      ),
    );
  }
}