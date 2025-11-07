import 'package:flutter/material.dart';
class tabbar_page extends StatefulWidget {
  const tabbar_page({super.key});

  @override
  State<tabbar_page> createState() => _tabbar_pageState();
}

class _tabbar_pageState extends State<tabbar_page> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.red,
            title: Text('tabbar'),
            bottom: TabBar(
                tabs: [
                  Tab( icon:Icon(Icons.home) ,  text:"Home" , ),
                  Tab( icon:Icon(Icons.alarm) ,  text:"alarm" , ),
                  Tab( icon:Icon(Icons.stop) ,  text:"stop" , ),
                ]
            ),
          ),

          body: TabBarView(
              children: [
                Container(
                  color: Colors.blue,
                ),
                Container(
                  color: Colors.purple,
                ),
                Container(
                  color: Colors.orange,
                ),

              ]
          ),
        )
    );
  }
}
