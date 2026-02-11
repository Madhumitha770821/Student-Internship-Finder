import 'package:flutter/material.dart';
import 'login_page.dart';
import 'signup_page.dart';
import 'profile_page.dart';
import 'home_page.dart';
import 'about_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // theme: ThemeData(
      //   primarySwatch: Colors.indigo,
      //   appBarTheme: const AppBarTheme(
      //     backgroundColor: Color.fromARGB(255, 237, 242, 242),
      //     foregroundColor: Colors.black,
      //     centerTitle: true,
      //   ),
      //   // elevatedButtonTheme: ElevatedButtonThemeData(
      //   //   style: ElevatedButton.styleFrom(
      //   //     backgroundColor: const Color.fromARGB(255, 67, 233, 117),
      //   //     foregroundColor: Colors.white,
      //   //     shape: RoundedRectangleBorder(
      //   //       borderRadius: BorderRadius.circular(10),
      //   //     ),
      //   //   ),
      //   // ),
      // ),

      // 👇 First screen
      initialRoute: '/login',

      // 👇 Routes
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
