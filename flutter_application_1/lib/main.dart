import 'package:flutter/material.dart';

// import các bài
import 'package:flutter_application_1/count_color.dart';
import 'package:flutter_application_1/MyApp.dart';
import 'package:flutter_application_1/classroom.dart';
import 'package:flutter_application_1/drawer.dart';
import 'package:flutter_application_1/formregiter.dart';
import 'package:flutter_application_1/locationlist1.dart';
import 'package:flutter_application_1/locationlist2.dart';
import 'package:flutter_application_1/countdown.dart';
import 'package:flutter_application_1/countnumber.dart';
import 'package:flutter_application_1/my_product.dart';
import 'package:flutter_application_1/B13/Login_profile.dart';
import 'package:flutter_application_1/myhomepage.dart';
import 'package:flutter_application_1/api.dart';
import 'package:flutter_application_1/myplace.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/// ===================
/// MÀN HÌNH MENU CHÍNH
/// ===================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài tập Flutter"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _menuItem(context, "Bài 1 - Home", const MyHomePage()),
          _menuItem(context, "Bài 2 - Location 1", const locationlist1()),
          _menuItem(context, "Bài 3 - Location 2", const LocationList2()),
          _menuItem(context, "Bài 4 - Place", const MyPlace()),
          _menuItem(context, "Bài 5 - Đếm số", Countnumber()),
          _menuItem(context, "Bài 6 - Đếm ngược", const CountDown()),
          _menuItem(context, "Bài 7 - Đếm số đổi màu", const CountColorPage()),
          _menuItem(context, "Bài 8 - Đăng nhập", const LoginPage()),
          _menuItem(context, "Bài 9 - Đăng ký", const RegisterPage()),
          _menuItem(context, "Bài 10 - API Product", const MyProduct()),
          _menuItem(context, "Bài 11 - API Product", const B13_login()), // emilys   emilyspass
          
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          alignment: Alignment.centerLeft,
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
