import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔵 LEFT SIDE - PERSONAL DETAILS
            Expanded(
              flex: 2,
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [

                      Center(
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.indigo,
                          child: Icon(Icons.person,
                              size: 45, color: Colors.white),
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        "Madhu Mitha",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),
                      Text("Department: Computer Science"),
                      SizedBox(height: 5),
                      Text("Year: 3rd Year"),

                      SizedBox(height: 15),

                      Text(
                        "Skills",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("• Flutter Development"),
                      Text("• UI Design"),
                      Text("• Basic Backend (Firebase)"),

                      SizedBox(height: 15),

                      Text(
                        "Projects",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("• AI Fitness Coach App"),
                      Text("• Internship Portal App"),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(width: 20),

            // 🟣 RIGHT SIDE - APPLIED INTERNSHIPS
            Expanded(
              flex: 1,
              child: Column(
                children: [
                    const Text(
        "Internships Applied",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const ListTile(
                      leading: Icon(Icons.work, color: Colors.indigo),
                      title: Text("Flutter Developer Intern"),
                      subtitle: Text("Tech Solutions Pvt Ltd"),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const ListTile(
                      leading: Icon(Icons.work, color: Colors.indigo),
                      title: Text("UI/UX Design Intern"),
                      subtitle: Text("Creative Studio"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
