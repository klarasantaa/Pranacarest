import 'package:flutter/material.dart';
import '../../../core/services/auth_service.dart';
import '../../doctor/dashboard/doctor_dashboard_screen.dart';
import '../../patient/home/patient_home_screen.dart';
import '../../admin/dashboard/admin_dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  final String role;

  const LoginScreen({
    super.key,
    required this.role,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final authService =
      AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text("${widget.role} Login"),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller:
                  emailController,
              decoration:
                  const InputDecoration(
                labelText: "Email",
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller:
                  passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(
                labelText: "Password",
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                final result =
                    await authService.login(
                  email:
                      emailController.text,
                  password:
                      passwordController
                          .text,
                );

                if (!mounted) return;

                if (result != null) {
                  _show(result);
                  return;
                }

                final user =
                    await authService
                        .getCurrentUser();

                if (user == null) {
                  _show(
                    "User tidak ditemukan",
                  );
                  return;
                }

                if (user['role'] !=
                    widget.role) {
                  _show(
                    "Role tidak sesuai",
                  );
                  return;
                }

                if (widget.role ==
                    "admin") {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AdminDashboardScreen(),
                    ),
                  );
                }

                if (widget.role ==
                    "doctor") {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const DoctorDashboardScreen(),
                    ),
                  );
                }

                if (widget.role ==
                    "patient") {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PatientHomeScreen(),
                    ),
                  );
                }
              },
              child:
                  const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }

  void _show(String text) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(text),
      ),
    );
  }
}