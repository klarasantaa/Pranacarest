import 'package:flutter/material.dart';
import '../login/admin_login_screen.dart';
import '../login/login_screen.dart';
import '../register/register_doctor_screen.dart';
import '../register/register_patient_screen.dart';
class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.medical_services,
                size: 100,
                color: Color(0xFF2454D3),
              ),

              const SizedBox(height: 20),

              const Text(
                "PranaCare",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Choose your role",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AdminLoginScreen(),
                      ),
                    );
                  },
                  child: const Text("Admin"),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(
            role: "doctor",
          ),
        ),
      );
    },
    child: const Text("Doctor"),
  ),
),

TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const RegisterDoctorScreen(),
      ),
    );
  },
  child: const Text(
    "Register as Doctor",
  ),
),

const SizedBox(height: 20),

              SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(
            role: "patient",
          ),
        ),
      );
    },
    child: const Text("Patient"),
  ),
),

TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const RegisterPatientScreen(),
      ),
    );
  },
  child: const Text(
    "Register as Patient",
  ),
),
            ],
          ),
        ),
      ),
    );
  }
}