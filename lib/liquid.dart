import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
class Liquid_swipe_page extends StatefulWidget {
  const Liquid_swipe_page({super.key});

  @override
  State<Liquid_swipe_page> createState() => _Liquid_swipe_pageState();
}

class _Liquid_swipe_pageState extends State<Liquid_swipe_page> {



  @override
  Widget build(BuildContext context) {
    final Pages=[
      Container(
        height: 700,
        width: 400,
        color: Colors.red,
        child: Column(
          children: [
            Text("this is liquid swipe"),
            Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSmizXAzo86RPJdegXBRa2HtVzHIdlki9WJQ&s",fit:BoxFit.fill,),
          ],
        ) ,
        
        
      ),
      Container(
        height: 700,
        width: 400,
        color: Colors.lightBlue,
        child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDGjsH6GSsRKObX5W2hDTWazF0tsmMz6XE3g&s",fit: BoxFit.fill,),
      ),

      Container(
        height: 700,
        width: 400,
        color: Colors.purple,
        child: Image.network("https://hips.hearstapps.com/hmg-prod/images/nascar-001-1526584440.jpg?resize=640:*",fit:BoxFit.fill,),
      ),

    ];
    return Scaffold(
      
      body: LiquidSwipe(pages: Pages,slideIconWidget: Icon(Icons.arrow_forward),
      enableLoop: true,
      ),
    );
  }
}
