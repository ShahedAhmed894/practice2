import 'package:flutter/material.dart';
class livecoding_page extends StatefulWidget {
  const livecoding_page({super.key});

  @override
  State<livecoding_page> createState() => _livecoding_pageState();
}

class _livecoding_pageState extends State<livecoding_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("live coding "),
        backgroundColor: Colors.greenAccent,
        centerTitle: true,
      ),
      body: Center(
child: Padding(
  padding: const EdgeInsets.all(8.0),
  child: Column(
    children: [
      Row(
        children: [
          Flexible(
            flex: 3,
              child: Container(

                color: Colors.blue,
                child: Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book."),

              ),

          ),
          SizedBox(
            width: 8,
          ),
          Flexible(
            flex: 3,
            child: Container(

              color: Colors.red,
              child: Center(
                child: Flexible(

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(


                      child: Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",style: TextStyle( color: Colors.white),),
                      color: Colors.grey,

                    ),
                  ),
                ),
              ),


            ),

          ),
          SizedBox(width: 8,),
          Flexible(
            flex: 3,
            child: Container(

              color: Colors.orange,
              child: Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book."),

            ),

          ),


        ],
      ),
      SizedBox(height: 8,),
      Flexible(
        flex: 3,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.red,width: 5)
          ),
          child: Column(
            children: [
              ListTile(
                title: Text("this is class"),
                tileColor: Color(0xff438542),
              ),
              ListTile(
                title: Text("this is class"),
                tileColor: Color(0xff428573),
              ),
              ListTile(
                title: Text("this is class"),
                tileColor: Color(0xff514288),

              ),
            ],
          ),
        ),

      ),
    ],
  ),
),
      ),
    );
  }
}
