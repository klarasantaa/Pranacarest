import 'package:flutter/material.dart';
import '../../../core/services/auth_service.dart';

class RegisterDoctorScreen
    extends StatefulWidget {
  const RegisterDoctorScreen({
    super.key,
  });

  @override
  State<RegisterDoctorScreen>
      createState() =>
          _RegisterDoctorScreenState();
}

class _RegisterDoctorScreenState
    extends State<
        RegisterDoctorScreen> {
  final authService =
      AuthService();

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final specialistController =
      TextEditingController();

  final strController =
      TextEditingController();

  final sipController =
      TextEditingController();

  final hospitalController =
      TextEditingController();

  final experienceController =
      TextEditingController();

  final educationController =
      TextEditingController();

  final addressController =
      TextEditingController();

  final feeController =
      TextEditingController();

  String gender =
      'Laki-laki';

  bool loading = false;

  Future<void> register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController
            .text
            .isEmpty ||
        specialistController
            .text
            .isEmpty ||
        strController
            .text
            .isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Lengkapi data dokter',
          ),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final result =
        await authService.register(
      name:
          nameController.text,
      email:
          emailController.text,
      password:
          passwordController.text,
      role: 'doctor',

      phone:
          phoneController.text,
      gender: gender,
      specialist:
          specialistController.text,
      strNumber:
          strController.text,
      sipNumber:
          sipController.text,
      hospital:
          hospitalController.text,
      experience:
          experienceController.text,
      education:
          educationController.text,
      practiceAddress:
          addressController.text,
      consultationFee:
          feeController.text,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (result == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Registrasi berhasil, tunggu persetujuan admin',
          ),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(result),
        ),
      );
    }
  }

  Widget field(
    String label,
    TextEditingController c,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 15,
      ),
      child: TextField(
        controller: c,
        decoration:
            InputDecoration(
          labelText: label,
          border:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(
              15,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Doctor Register",
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(
          20,
        ),
        child: ListView(
          children: [
            field(
              "Nama Lengkap",
              nameController,
            ),
            field(
              "Email",
              emailController,
            ),
            field(
              "Password",
              passwordController,
            ),
            field(
              "Nomor HP",
              phoneController,
            ),

            DropdownButtonFormField<
                String>(
                initialValue: gender,
              decoration:
                  InputDecoration(
                labelText:
                    "Jenis Kelamin",
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    15,
                  ),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value:
                      'Laki-laki',
                  child:
                      Text(
                    'Laki-laki',
                  ),
                ),
                DropdownMenuItem(
                  value:
                      'Perempuan',
                  child:
                      Text(
                    'Perempuan',
                  ),
                ),
              ],
              onChanged: (v) {
                setState(() {
                  gender = v!;
                });
              },
            ),

            const SizedBox(
              height: 15,
            ),

            field(
              "Spesialis",
              specialistController,
            ),
            field(
              "Nomor STR",
              strController,
            ),
            field(
              "Nomor SIP",
              sipController,
            ),
            field(
              "Rumah Sakit/Klinik",
              hospitalController,
            ),
            field(
              "Pengalaman (Tahun)",
              experienceController,
            ),
            field(
              "Pendidikan",
              educationController,
            ),
            field(
              "Alamat Praktik",
              addressController,
            ),
            field(
              "Biaya Konsultasi",
              feeController,
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              height: 55,
              child:
                  ElevatedButton(
                onPressed:
                    loading
                        ? null
                        : register,
                child:
                    loading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Daftar Dokter",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}