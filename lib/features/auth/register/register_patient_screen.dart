import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/auth_service.dart';

class RegisterPatientScreen
    extends StatefulWidget {
  const RegisterPatientScreen({
    super.key,
  });

  @override
  State<RegisterPatientScreen>
      createState() =>
          _RegisterPatientScreenState();
}

class _RegisterPatientScreenState
    extends State<
        RegisterPatientScreen> {
  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final addressController =
      TextEditingController();

  String gender = "Laki-laki";

  final authService =
      AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Patient Register",
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller:
                  nameController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Nama Lengkap",
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            TextField(
              controller:
                  emailController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Email",
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            TextField(
              controller:
                  passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(
                labelText:
                    "Password",
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            TextField(
              controller:
                  phoneController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Nomor HP",
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            DropdownButtonFormField<String>(
              initialValue: gender,
              decoration:
                  const InputDecoration(
                labelText:
                    "Jenis Kelamin",
              ),
              items: const [
                DropdownMenuItem(
                  value:
                      "Laki-laki",
                  child:
                      Text(
                    "Laki-laki",
                  ),
                ),
                DropdownMenuItem(
                  value:
                      "Perempuan",
                  child:
                      Text(
                    "Perempuan",
                  ),
                ),
              ],
              onChanged: (value) {
                gender =
                    value!;
              },
            ),
            const SizedBox(
              height: 15,
            ),
            TextField(
              controller:
                  addressController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    "Alamat",
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  ElevatedButton(
                onPressed:
                    () async {
                  final result =
                      await authService
                          .register(
                    name:
                        nameController
                            .text,
                    email:
                        emailController
                            .text,
                    password:
                        passwordController
                            .text,
                    role:
                        'patient',
                  );

                  if (!mounted) {
                    return;
                  }

                  if (result ==
                      null) {
                    final uid =
                        authService
                            .auth
                            .currentUser!
                            .uid;

                    await FirebaseFirestore
                        .instance
                        .collection(
                          'users',
                        )
                        .doc(uid)
                        .update({
                      'phone':
                          phoneController
                              .text,
                      'gender':
                          gender,
                      'address':
                          addressController
                              .text,
                    });

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content:
                            Text(
                          'Registrasi berhasil',
                        ),
                      ),
                    );

                    Navigator.pop(
                        context);
                  } else {
                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      SnackBar(
                        content:
                            Text(
                          result,
                        ),
                      ),
                    );
                  }
                },
                child:
                    const Text(
                  "Register",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}