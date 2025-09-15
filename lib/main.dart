import 'package:flutter/material.dart';
import 'package:instagram/HomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // إخفاء الشريط الأحمر
      title: 'Instagram UI Clone',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(), // الصفحة التي تظهر أولاً
    );
  }
}

