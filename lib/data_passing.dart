import 'package:flutter/material.dart';
import 'package:practice2/data_passing2.dart';
class data_passing_widget extends StatefulWidget {
  const data_passing_widget({super.key});

  @override
  State<data_passing_widget> createState() => _data_passing_widgetState();
}

class _data_passing_widgetState extends State<data_passing_widget> {

  final  String Ford = "Mustang";
  final  String Ford2 = "muscle";

  final TextEditingController controller_1 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("data passing input"),
        centerTitle: true,
      ),
      body:Center(
        child: Column(
          children: [
            ElevatedButton(
                onPressed: () {
                  // Navigator.push(context, MaterialPageRoute(builder:(context) => data_passing_widget2(Output:Ford,Output2:Ford2 ,),));
                },
                child: Text("press")
            ),

            SizedBox(height: 20,),

            ElevatedButton(
                onPressed: () {
                  // Navigator.push(context, MaterialPageRoute(builder:(context) => data_passing_widget2(Output3:"this is car ",Output4:5),));
                },
                child: Text("press 2")

            ),
            SizedBox(height: 20,),

            TextField(controller: controller_1 ,),
            ElevatedButton(
                onPressed: () {
                  String text = controller_1.text;
                  Navigator.push(context, MaterialPageRoute(builder: (context) => data_passing_widget2(data:text,  ),));
                },
                child: Text("press me"))
          ],
        ),
      ),
    );
  }
}
