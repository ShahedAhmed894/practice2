import 'package:flutter/material.dart';
class content_page extends StatefulWidget {
  const content_page({super.key});

  @override
  State<content_page> createState() => _content_pageState();
}

class _content_pageState extends State<content_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Container(
    width: 160,
    height: 100,
    decoration: BoxDecoration(
    gradient: const LinearGradient(
    colors: [Color(0xFF2C3E50), Color(0xFF34495E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(50),
    ),
    ));
  }
}
