import 'package:flutter/material.dart';
import 'package:flutter_project/views/login_page.dart';
import 'package:flutter_project/views/register_page.dart';
import 'package:flutter_project/views/splash_screen.dart';

main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bakerie',
      theme: ThemeData(primarySwatch: Colors.blue),

      initialRoute: '/splash',
      // initialRoute: '/login',

      routes: {
        '/splash': (context) => SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
      },
    );
  }
}
