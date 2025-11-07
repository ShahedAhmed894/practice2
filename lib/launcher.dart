import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class urlauncher_page extends StatefulWidget {
  const urlauncher_page({super.key});

  @override
  State<urlauncher_page> createState() => _urlauncher_pageState();
}

class _urlauncher_pageState extends State<urlauncher_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("Ur Launcher"),
        centerTitle: true,
      ),
      body: Column(
        children: [

          GestureDetector(
            onTap: () async {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Cliked")));
              const Shahed='https://www.lamborghini.com/en-en/models/urus#val-ht';
              if( await canLaunch(Shahed)
              )
              {
              await launch(Shahed,enableJavaScript: true, forceWebView: true);
              }
            },
            child: Container(
              height: 100,
              width: 100,
            child: Image.network("https://images.pexels.com/photos/810357/pexels-photo-810357.jpeg?cs=srgb&dl=pexels-mikebirdy-810357.jpg&fm=jpg"),

            ),
          ),
        ],
      ),
    );
  }
}
