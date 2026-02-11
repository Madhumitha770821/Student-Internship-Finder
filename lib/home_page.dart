import 'package:flutter/material.dart';
import 'internshiplist_page.dart';
import 'applied_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    InternshipListPage(),
    AppliedPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      // ✅ Modern AppBar
      appBar: AppBar(
        title: const Text(
          "Internship Portal",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color:Colors.black,
            
          ),
        ),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
               
                Color.fromARGB(255, 235, 221, 236),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      // ✅ Body
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: pages[selectedIndex],
      ),

      // ✅ Modern Bottom Navigation
      bottomNavigationBar: Container(
  decoration: const BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
      )
    ],
  ),
  child: BottomNavigationBar(
    currentIndex: selectedIndex,
    selectedItemColor: Colors.indigo,
    unselectedItemColor: Colors.grey,
    backgroundColor: Colors.white,
    type: BottomNavigationBarType.fixed,
    onTap: (index) {
      setState(() {
        selectedIndex = index;
      });
    },
    items: const [
      BottomNavigationBarItem(
          icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(
          icon: Icon(Icons.work), label: "Applied"),
      BottomNavigationBarItem(
          icon: Icon(Icons.person), label: "Profile"),
    ],
  ),
),

    );
  }
}
