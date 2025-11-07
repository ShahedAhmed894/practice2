import 'package:flutter/material.dart';
class Homework3 extends StatefulWidget {
  const Homework3({super.key});

  @override
  State<Homework3> createState() => _Homework3State();
}

class _Homework3State extends State<Homework3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Home work 3"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
              child: Row(children: [
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width/2.1,
                  color: Colors.blue,
                  child: Text("Debit Amount:"),
                ),
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width/2.1,
                  color: Colors.yellow,
                  child: Text("Credit Amount:"),
                ),
              ],
              ),
            ),
            Container(
              height: 200,
              width: MediaQuery.of(context).size.width,
              color: Colors.blueGrey,
              child: Text("Total Amount:"),
            ),
            Card(
              child: ListTile( 
                // leading: Icon(Icons.supervised_user_circle),
                leading: CircleAvatar(
                  backgroundImage: AssetImage("assets/shahed.jpg"),
                ),
                title: Text("Shahed"),
                subtitle: Text("01726156318"),
                trailing: Icon(Icons.phone),
                
              ),
            ),
            
            // ListTile(
            //   leading: Icon(Icons.phone),
            //   subtitle: Text("Phone No:"),
            // ),
          ],
        ),
      ),
    );
  }
}
