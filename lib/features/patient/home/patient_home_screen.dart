import 'package:flutter/material.dart';
import '../../../data/healt_articles.dart';
import '../doctor/doctor_list_screen.dart';
import '../consultation/patient_chat_screen.dart';
import '../history/patient_history_screen.dart';
import '../profile/patient_profile_screen.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({
    super.key,
  });

  @override
  State<PatientHomeScreen>
      createState() =>
          _PatientHomeScreenState();
}

class _PatientHomeScreenState
    extends State<
        PatientHomeScreen> {
  int currentIndex = 0;

  final pages = const [
    PatientDashboard(),
    DoctorListScreen(),
    PatientChatScreen(),
    PatientHistoryScreen(),
    PatientProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex:
            currentIndex,
        type:
            BottomNavigationBarType
                .fixed,
        onTap: (value) {
          setState(() {
            currentIndex =
                value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon:
                Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.medical_services,
            ),
            label: "Doctor",
          ),
          BottomNavigationBarItem(
            icon:
                Icon(Icons.chat),
            label: "Chat",
          ),
          BottomNavigationBarItem(
            icon:
                Icon(Icons.history),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon:
                Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class PatientDashboard
    extends StatelessWidget {
  const PatientDashboard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "PranaCare",
        ),
      ),
      body: ListView(
        padding:
            const EdgeInsets.all(
          20,
        ),
        children: [
          Container(
            padding:
                const EdgeInsets
                    .all(20),
            decoration:
                BoxDecoration(
              color:
                  Colors.blue,
              borderRadius:
                  BorderRadius
                      .circular(
                20,
              ),
            ),
            child:
                const Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  "Selamat Datang",
                  style:
                      TextStyle(
                    color:
                        Colors.white,
                    fontSize:
                        24,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Konsultasikan kesehatan Anda dengan dokter profesional.",
                  style:
                      TextStyle(
                    color:
                        Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          SizedBox(
            height: 55,
            child:
                ElevatedButton.icon(
              icon:
                  const Icon(
                Icons.search,
              ),
              label:
                  const Text(
                "Cari Dokter",
              ),
              onPressed:
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (_) =>
                            const DoctorListScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          const Text(
            "Informasi Kesehatan",
            style:
                TextStyle(
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          ...healthArticles.map(
            (e) => Card(
              child: ListTile(
                leading:
                    const CircleAvatar(
                  child: Icon(
                    Icons
                        .health_and_safety,
                  ),
                ),
                title:
                    Text(
                  e.title,
                ),
                subtitle:
                    Text(
                  e.description,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}