import 'package:flutter/material.dart';
import 'package:mansur_ders/components/textform.dart';
import 'package:mansur_ders/pages/home_page.dart';
import 'package:mansur_ders/pages/login_pages.dart';
import 'package:mansur_ders/pages/registr_page.dart';
import 'package:mansur_ders/pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'splash',
      routes: {
        'splash':(context)=>SplashPage(),
        'login': (context)=>LoginPage(),
        'home': (context)=>HomePage(),
        'registr': (context)=>RegistrPage(),

      },
      home: LoginPage(),
    );
  }
}
