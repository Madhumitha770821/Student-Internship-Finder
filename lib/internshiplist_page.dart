import 'package:flutter/material.dart';
import 'internshipdetails_page.dart';

class InternshipListPage extends StatelessWidget {
  const InternshipListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final internships = [
      {
        "title": "Flutter Developer Intern",
        "company": "Tech Solutions",
        "stipend": "₹8,000 / month"
      },
      {
        "title": "Web Developer Intern",
        "company": "WebWorks",
        "stipend": "₹7,000 / month"
      },
    ];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color.fromARGB(255, 244, 245, 246) , Color.fromARGB(255, 235, 238, 242)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: internships.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 213, 192, 192).withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  internships[index]["title"]!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 15, 7, 7),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  internships[index]["company"]!,
                  style: const TextStyle(color: Color.fromARGB(179, 10, 6, 6)),
                ),
                const SizedBox(height: 8),
                Text(
                  internships[index]["stipend"]!,
                  style: const TextStyle(color: Color.fromARGB(255, 11, 5, 5)),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white,  
    foregroundColor: Colors.indigo,
    side: const BorderSide(color: Colors.indigo),
  ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => InternshipDetailPage(
                            title: internships[index]["title"]!,
                          ),
                        ),
                      );
                    },
                    child: const Text("View Details"),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
