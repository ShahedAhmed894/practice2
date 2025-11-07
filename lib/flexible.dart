import 'package:flutter/material.dart';
class flexible_page extends StatefulWidget {
  const flexible_page({super.key});

  @override
  State<flexible_page> createState() => _flexible_pageState();
}

class _flexible_pageState extends State<flexible_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("flexible class"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Row(
          children: [
            Flexible(
              flex: 3,
                child: Container(
                  color: Colors.blue,
                  child: Text ( "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book."),
                ),
            ),
            Flexible(
              flex: 2,
              child: Container(
                color: Colors.red,
                child: Text ( "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book."),
              ),
            ),
            Flexible(
              flex: 4,
              child: Container(
                color: Colors.purple,
                child: Text ( "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book."),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
