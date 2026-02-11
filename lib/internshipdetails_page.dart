import 'package:flutter/material.dart';

class InternshipDetailPage extends StatelessWidget {
  final String title;

  const InternshipDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Internship Details"
      ),backgroundColor:Color.fromARGB(255, 244, 242, 245),foregroundColor: Colors.black,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color:Colors.black)),
            const SizedBox(height: 10),
            const Text("Duration: 3 Months"),
            const Text("Stipend: ₹8000 / month"),
            const Text("Skills: Flutter, Firebase"),
            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 248, 248, 248),
    foregroundColor: const Color.fromARGB(255, 15, 2, 2),
  ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Applied Successfully"),
                      content:
                          const Text("Your application has been submitted."),
                      actions: [
                        TextButton(
                          onPressed: () =>
                              Navigator.pop(context),
                          child: const Text("OK"),
                        )
                      ],
                    ),
                  );
                },
                child: const Text("Apply Now"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
