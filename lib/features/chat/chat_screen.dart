import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/chat_service.dart';
import '../../core/services/payment_service.dart';

class ChatScreen extends StatefulWidget {
  final String roomId;
  final String senderId;
  final String appointmentId;

  const ChatScreen({
    super.key,
    required this.roomId,
    required this.senderId,
    required this.appointmentId,
  });

  @override
  State<ChatScreen> createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends State<ChatScreen> {
  final ChatService service =
      ChatService();

  final controller =
      TextEditingController();

  bool paid = false;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    checkPayment();
  }

  Future<void> checkPayment() async {
    paid =
        await PaymentService()
            .isPaymentPaid(
      widget.appointmentId,
    );

    setState(() {
      loading = false;
    });
  }

  Future<void> send() async {
    if (controller.text.isEmpty) {
      return;
    }

    await service.sendMessage(
      roomId: widget.roomId,
      senderId: widget.senderId,
      message: controller.text,
    );

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    if (!paid) {
      return Scaffold(
        appBar: AppBar(
          title:
              const Text("Chat"),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Icon(
                Icons.lock,
                size: 100,
                color: Colors.grey,
              ),
              SizedBox(height: 20),
              Text(
                "Chat terkunci",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Selesaikan pembayaran terlebih dahulu",
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Consultation Chat"),
      ),
      body: Column(
        children: [
          Expanded(
            child:
                StreamBuilder<
                    QuerySnapshot>(
              stream:
                  service.getMessages(
                widget.roomId,
              ),
              builder:
                  (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                final docs =
                    snapshot.data!.docs;

                return ListView.builder(
                  itemCount:
                      docs.length,
                  itemBuilder:
                      (context, index) {
                    final data =
                        docs[index];

                    final isMe =
                        data['senderId'] ==
                            widget.senderId;

                    return Align(
                      alignment:
                          isMe
                              ? Alignment
                                  .centerRight
                              : Alignment
                                  .centerLeft,
                      child:
                          Container(
                        margin:
                            const EdgeInsets.all(
                          8,
                        ),
                        padding:
                            const EdgeInsets.all(
                          12,
                        ),
                        decoration:
                            BoxDecoration(
                          color:
                              isMe
                                  ? Colors.blue
                                  : Colors.grey
                                      .shade300,
                          borderRadius:
                              BorderRadius.circular(
                            15,
                          ),
                        ),
                        child: Text(
                          data[
                              'message'],
                          style:
                              TextStyle(
                            color:
                                isMe
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child:
                    TextField(
                  controller:
                      controller,
                  decoration:
                      const InputDecoration(
                    hintText:
                        "Type message...",
                  ),
                ),
              ),
              IconButton(
                icon:
                    const Icon(
                  Icons.send,
                ),
                onPressed: send,
              ),
            ],
          ),
        ],
      ),
    );
  }
}