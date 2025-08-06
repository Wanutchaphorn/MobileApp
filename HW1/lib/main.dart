import 'package:flutter/material.dart';
import 'package:flutter_application_1/contact.dart';
import 'package:flutter_application_1/hobby.dart';
import 'package:flutter_application_1/me.dart';
import 'package:flutter_application_1/study.dart';
import 'package:flutter_application_1/traval.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: const Text('MyApp')),
          backgroundColor: const Color(0xFFF8BBD0),
        ),
        body: const TabBarView(
          children: [Me(), Hobby(), Study(), Contact(), Traval()],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF8BBD0), Color(0xFFB2EBF2), Color(0xFFC8E6C9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: TabBar(
            isScrollable: false,
            labelStyle: TextStyle(fontSize: 14),
            labelPadding: EdgeInsets.only(bottom: 4),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 4, color: Color(0xFF81D4FA)),
              insets: EdgeInsets.symmetric(horizontal: 16.0),
            ),
            labelColor: Colors.black87,
            unselectedLabelColor: Colors.black54,
            tabs: [
              Tab(icon: Icon(Icons.home, size: 32), text: 'หน้าแรก'),
              Tab(icon: Icon(Icons.piano, size: 32), text: 'งานอดิเรก'),
              Tab(icon: Icon(Icons.school, size: 32), text: 'การศึกษา'),
              Tab(icon: Icon(Icons.contact_mail, size: 32), text: 'ติดต่อ'),
              Tab(
                icon: Icon(Icons.airplane_ticket, size: 32),
                text: 'การท่องเที่ยว',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
