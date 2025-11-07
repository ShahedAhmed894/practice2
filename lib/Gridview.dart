import 'package:flutter/material.dart';
class gridview_page extends StatefulWidget {
  const gridview_page({super.key});

  @override
  State<gridview_page> createState() => _gridview_pageState();
}

class _gridview_pageState extends State<gridview_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("grid view wiget"),
      ),
      body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
          mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              height: 100,
              width: 100,
              color: Colors.blue,

            );
          },
      ),
    );
  }
}
