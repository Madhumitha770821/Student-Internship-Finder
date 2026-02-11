import 'package:flutter/material.dart';

class AppliedPage extends StatelessWidget {
  const AppliedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Card(
          child: ListTile(
            title: Text("Flutter Developer Intern"),
            subtitle: Text("Status: Applied"),
          ),
        ),
        Card(
          child: ListTile(
            title: Text("Web Developer Intern"),
            subtitle: Text("Status: Selected"),
          ),
        ),
      ],
    );
  }
}
