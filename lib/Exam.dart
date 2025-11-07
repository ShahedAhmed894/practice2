import 'package:flutter/material.dart';
class exam_page extends StatefulWidget {
  const exam_page({super.key});

  @override
  State<exam_page> createState() => _exam_pageState();
}

class _exam_pageState extends State<exam_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("exam"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
           Stack(
             children: [
               Container(
                 width: 500,
                 height: 500,

                 decoration: BoxDecoration( color: Colors.blue, borderRadius: BorderRadius.circular(500) ),

               ),
               Container (
                 margin: EdgeInsets.only( left: 70,top: 70),
                 width: 350,
                 height: 350,

                decoration: BoxDecoration(image: DecorationImage(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnvPRdD4T9ob5qp3GQ7q87YGAcge1N5stLPA&s",),fit: BoxFit.fill ) ,  color: Colors.blue, borderRadius: BorderRadius.circular(160)),
                 //decoration: BoxDecoration( borderRadius: BorderRadius.circular(150)),
               ),

             ],),
            Container(
              width: 350,
              height:50,
              color: Colors.yellow,
              child: Text("exam"),
            ),
          ],
        ),

      ),

    );
  }
}
