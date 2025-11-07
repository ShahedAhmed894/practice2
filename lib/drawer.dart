import 'package:flutter/material.dart';
class Drawer_page extends StatefulWidget {
  const Drawer_page({super.key});

  @override
  State<Drawer_page> createState() => _Drawer_pageState();
}

class _Drawer_pageState extends State<Drawer_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("Drawer"),
      ),
      body: Center(
        child: Text("this is home page center"),

      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: UserAccountsDrawerHeader(
                accountName: Text("Shahed Ahmed"),
                accountEmail: Text("shahed@gmail.com"),
                currentAccountPicture: Image.asset("shahed.jpg"),
                currentAccountPictureSize: Size.square(40),
                
              ),
              
            ),
            Card(
              child: ListTile(
                title: Text("Home"),
                leading: Icon(Icons.home),
              ),
            ),
            Card(
              child: ListTile (
                title: Text("Contact"),
                leading: Icon(Icons.call),
              ),
            ),
            Card(
              child: ListTile (
                title: Text("Employee list"),
                leading: Icon(Icons.group),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Privacy policy"),
                leading: Icon(Icons.privacy_tip),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Logout"),
                leading: Icon(Icons.logout),
              ),
            ),
          ],
        ),
      ),
      
    );
  }
}
