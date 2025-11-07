import 'package:flutter/material.dart';
class Homework2 extends StatefulWidget {
  const Homework2({super.key});

  @override
  State<Homework2> createState() => _Homework2State();
}

class _Homework2State extends State<Homework2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightGreenAccent,
        title: Text("home work 2"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Card(
            child: ExpansionTile(
              leading: Icon(Icons.circle),
              backgroundColor: Colors.orange,
              collapsedBackgroundColor: Colors.black,
              collapsedIconColor: Colors.yellow,
              collapsedTextColor: Colors.blue,
              title: Text("this is expandable list tile"),
              children: [
                Container(

                  height: 300,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.blue,

                  child: Card(
                    child: ListTile(title: Text("Name:Shahed"),
                    ),
                  ),

                ),
                Container(
                  height: 300,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.blue,

                  child: Column(
                    children: [
                      Card(
                        child: ListTile(title: Icon(Icons.home),
                        ),
                      ),
                      Card(
                        child: ListTile(title: Icon(Icons.home),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      height: 300,
                      width: MediaQuery.of(context).size.width/3.1,
                      color: Colors.green,


                    ),
                    Container(
                      height: 300,
                      width: MediaQuery.of(context).size.width/3.1,
                      color: Colors.red,


                    ),
                    Container(
                      height: 300,
                      width: MediaQuery.of(context).size.width/3.1,
                      color: Colors.yellow,
                      child: Image.asset("shahed.jpg"),


                    ),
                  ],
                ),
              ],
              
              
            ),
          ),
        ],
      ),
    );
  }
}
