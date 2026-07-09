import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'features/auth/choose_role/choose_role_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);

await FirebaseFirestore.instance
    .collection('test')
    .add({
  'name': 'PranaCare',
  'time': DateTime.now().toString(),
});

  runApp(const PranaCareApp());
}

class PranaCareApp extends StatelessWidget {
  const PranaCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PranaCare',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      home: const ChooseRoleScreen(),
    );
  }
}