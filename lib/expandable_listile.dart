import 'package:flutter/material.dart';
class Expandable_listile_page extends StatefulWidget {
  const Expandable_listile_page({super.key});

  @override
  State<Expandable_listile_page> createState() => _Expandable_listile_pageState();
}

class _Expandable_listile_pageState extends State<Expandable_listile_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          Card(
            child: ExpansionTile(
              backgroundColor: Colors.yellow,
                collapsedBackgroundColor: Colors.red,
                collapsedIconColor: Colors.white,
                collapsedTextColor: Colors.greenAccent,
                iconColor: Colors.orange,
                title: Text("expandable list tile"),
              children: [
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.blue,
            
                ),
              ],
            ),
          ),
          Card(
            child: ExpansionTile( 
              title: Text("expandable list tile"),
              children: [
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.blue,
                  child: Image.network("https://m.media-amazon.com/images/S/pv-target-images/60584038eb68581eb517142cd2e75cf10fd54303bcd539d52d3dce7de09d04f5.jpg",fit:BoxFit.fill,),
            
                ),
              ],
            ),
          ),
          Card(
            child: ExpansionTile (
              title: Text("expandable list tile"),
              children: [
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.blue,
            
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
