import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/services/payment_service.dart';
import '../../../models/payment_model.dart';

class PaymentScreen extends StatefulWidget {
  final String appointmentId;
  final String doctorId;
  final String doctorName;

  const PaymentScreen({
    super.key,
    required this.appointmentId,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  State<PaymentScreen> createState() =>
      _PaymentScreenState();
}

class _PaymentScreenState
    extends State<PaymentScreen> {
  final service = PaymentService();

  String paymentMethod =
      'Transfer Bank';

  bool loading = false;

  int consultationFee = 0;

  @override
  void initState() {
    super.initState();
    getDoctorFee();
  }

  Future<void> getDoctorFee() async {
    final doc =
        await FirebaseFirestore.instance
            .collection('users')
            .doc(widget.doctorId)
            .get();

    if (!doc.exists) return;

    final data =
        doc.data()!;

    final fee =
        int.tryParse(
              data['consultationFee']
                      ?.toString() ??
                  '0',
            ) ??
            0;

    setState(() {
      consultationFee = fee;
    });
  }

  Future<void> pay() async {
    setState(() {
      loading = true;
    });

    final user =
        FirebaseAuth.instance.currentUser!;

    final payment = PaymentModel(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      appointmentId:
          widget.appointmentId,
      patientId: user.uid,
      doctorId: widget.doctorId,
      amount: consultationFee.toDouble(),
      paymentMethod:
          paymentMethod,
      status: 'paid',
      date:
          DateTime.now().toString(),
    );

    await service.createPayment(
      payment,
    );

    await FirebaseFirestore.instance
        .collection('notifications')
        .add({
      'userId':
          widget.doctorId,
      'title':
          'Pembayaran Baru',
      'message':
          'Pasien telah melakukan pembayaran.',
      'type': 'payment',
      'isRead': false,
      'createdAt':
          FieldValue.serverTimestamp(),
    });

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Pembayaran berhasil. Menunggu persetujuan dokter.',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Pembayaran",
        ),
      ),
      body: consultationFee == 0
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Padding(
              padding:
                  const EdgeInsets.all(
                20,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  const Text(
                    "Dokter",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  Text(
                    widget.doctorName,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Biaya Konsultasi",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Rp $consultationFee",
                    style:
                        const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    "Metode Pembayaran",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  DropdownButton<String>(
                    value:
                        paymentMethod,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value:
                            'Transfer Bank',
                        child: Text(
                          'Transfer Bank',
                        ),
                      ),
                      DropdownMenuItem(
                        value:
                            'Dana',
                        child:
                            Text('Dana'),
                      ),
                      DropdownMenuItem(
                        value:
                            'GoPay',
                        child:
                            Text('GoPay'),
                      ),
                      DropdownMenuItem(
                        value:
                            'OVO',
                        child:
                            Text('OVO'),
                      ),
                    ],
                    onChanged:
                        (value) {
                      setState(() {
                        paymentMethod =
                            value!;
                      });
                    },
                  ),
                  const Spacer(),
                  SizedBox(
                    width:
                        double.infinity,
                    height: 50,
                    child:
                        ElevatedButton(
                      onPressed:
                          loading
                              ? null
                              : pay,
                      child:
                          loading
                              ? const CircularProgressIndicator()
                              : const Text(
                                  "Bayar Sekarang",
                                ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}