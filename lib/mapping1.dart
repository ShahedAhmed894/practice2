import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class mapping_page_1 extends StatefulWidget {
  const mapping_page_1({super.key});

  @override
  State<mapping_page_1> createState() => _mapping_page_1State();
}

class _mapping_page_1State extends State<mapping_page_1> {

  // final List<Map<String,String>> data = [
  // {"name":"doraemon","age":"20"},
  //   {"name":"pokemon","age":"18"},
  //   {"name":"ben 10","age":"10"},
  // ];

  final List<Map<String,dynamic>> data = [
    {"name":"doraemon","age":20,"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6oBYJXpWr6vLF8BbPwdiErowh2_JOVAxn7Q&s","url":"https://youtu.be/WY8VOfjEgKU"},
    {"name":"pokemon","age":18,"img":"https://i.ytimg.com/vi/dCS-ECqOYt0/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBzuEw-PPUCVE61vcNtSqYJjF59Lg"},
    {"name":"ben 10","age":10,"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7m1RgxN8UpdURaeQ6ZJy9b9SymrTpXgPmHQ&s"},
  ];
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("mapping"),
        centerTitle: true,
      ),
      body: ListView(
        children: data.map(( data ){
          return
              Card(
                child: ListTile(
                  // leading: Icon(Icons.person),
                  title: Text( data ["name"]??""),
                  subtitle: Text( "${data ["age"]}" ),
                  leading: CircleAvatar(backgroundImage: NetworkImage(data["img"]),),
                  trailing: IconButton(
                      onPressed: () {
                        _launchURL(data["url"]);
                      },
                      icon: Icon(Icons.video_call),
                  ),
                  
                ),
              );


    }).toList(),
      ) ,
    );
  }
}
