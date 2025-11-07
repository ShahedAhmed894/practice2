import 'package:flutter/material.dart';
import 'package:r_container/r_container.dart';
class Bottomsheet_page extends StatefulWidget {
  const Bottomsheet_page({super.key});

  @override
  State<Bottomsheet_page> createState() => _Bottomsheet_pageState();
}

class _Bottomsheet_pageState extends State<Bottomsheet_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("this is about Bottom sheet"),
centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            TextButton(
                onPressed: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          height: 200,
                          width: MediaQuery.of(context).size.width,
                          color: Colors.red,
                        );
                      },
                  );
                },
                child: Text("Press me ")
            ),
            R_Container(
                title: "Shahed",
              imageUrl: "https://musicart.xboxlive.com/7/0c6e5100-0000-0000-0000-000000000002/504/image.jpg",
              callUrl: "01726156318",
              mailUrl: "shahedomi16@gmail.com",
            )
          ],
        ),
      ),
    );
  }
}
