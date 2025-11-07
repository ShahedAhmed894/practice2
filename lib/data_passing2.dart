

import 'package:flutter/material.dart';
class data_passing_widget2 extends StatefulWidget {

  // final String Output;
  // final String Output2;
  // final String Output3;
  // final int Output4;
  final String data;

  const data_passing_widget2(  {super.key,  required this.data});

  @override
  State<data_passing_widget2> createState() => _data_passing_widget2State();
}

class _data_passing_widget2State extends State<data_passing_widget2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text("data passing output"),
      ),
      body:Center(
        child: Column(
          children: [
            // Text(widget.Output3),
            Text("my output: ${widget.data}"),
          ],
        ),
      ),
    );
  }
}
