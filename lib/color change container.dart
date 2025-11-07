import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyHomePage_page()));
}

class MyHomePage_page extends StatefulWidget {
  @override
  State<MyHomePage_page> createState() => _MyHomePage_pageState();
}

class _MyHomePage_pageState extends State<MyHomePage_page> {
  bool isPurple = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("No Color Variable")),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              isPurple = !isPurple;
            });
          },
          child: Container(
            width: 200,
            height: 200,
            color: isPurple ?  (isPurple ? Colors.purple : Colors.green) : ( isPurple ? Colors.blue : Colors.red) , //kivhabe new aro akta color add korbo ?
            alignment: Alignment.center,
            child: Text(
              'Click Me',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}