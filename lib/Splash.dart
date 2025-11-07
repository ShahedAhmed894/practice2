import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practice2/Next.dart';

import 'Listview.dart';
class Splash_screen extends StatefulWidget {
  const Splash_screen({super.key});

  @override
  State<Splash_screen> createState() => _Splash_screenState();
}

class _Splash_screenState extends State<Splash_screen> {
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds:5), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>Next_page(),)),);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Container(
          color: Colors.blue,
          child: FlutterLogo(
            size: 400,

          ),
        ),
      ) ,
    );
  }
}
