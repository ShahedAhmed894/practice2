import 'package:flutter/material.dart';
class Stack_page extends StatefulWidget {
  const Stack_page({super.key});

  @override
  State<Stack_page> createState() => _Stack_pageState();
}

class _Stack_pageState extends State<Stack_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("Stack Class"),
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              height: 500,
              width: 500,
              color: Colors.red,
            ),
            Container(
              margin: EdgeInsets.only(left: 20,top: 30) ,
              height: 400,
              width: 400,
              color: Colors.green,
            ),
            Positioned(
              left: 10,
              top: 20,
              
              child: Container(
                height: 300,
                width: 300,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
