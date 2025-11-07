import 'package:flutter/material.dart';
class Next_page extends StatefulWidget {
  const Next_page({super.key});

  @override
  State<Next_page> createState() => _Next_pageState();
}

class _Next_pageState extends State<Next_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       toolbarHeight: 200,
       backgroundColor: Colors.red,
       title: Column(
         children: [
           Text("this is appbar"),
           Text("this is appbar"),
           Text("this is appbar"),
           Text("this is appbar"),
           Icon(Icons.home),
           Icon(Icons.home),
           Icon(Icons.home),
           Icon(Icons.home),

         ],
       ),
     ),
    );
  }
}
