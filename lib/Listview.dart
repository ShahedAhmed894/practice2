import 'package:flutter/material.dart';
class list_view extends StatefulWidget {
  const list_view({super.key});

  @override
  State<list_view> createState() => _list_viewState();
}

class _list_viewState extends State<list_view> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("List View"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 15,
          itemBuilder: (context, index) {
            return Card(elevation: 10,
              shadowColor: Colors.green,
              child: ListTile(
                title: Text("this is title $index"),
                subtitle: Text("this is subtitle $index"),
                leading: CircleAvatar(
                  //foregroundColor: Colors.blue,
                  //backgroundColor: Colors.yellow,
                  backgroundImage: NetworkImage("https://thumbs.dreamstime.com/b/personal-car-vector-icon-isometric-projection-green-passenger-automobile-illustration-isolated-white-background-city-86382276.jpg"),
                  //child: Text("ABC"),

                ),
              
              ),
            );
          },
      )
    );
  }
}
