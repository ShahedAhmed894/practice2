import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
class CvMaker2 extends StatefulWidget {
  final String name;
  final String last_name;
  final String greating_name;
  final String position_name;
  const CvMaker2({required this.position_name, required this.name,  required this.last_name, required this.greating_name,   });
  
  @override
  State<CvMaker2> createState() => _CvMaker2State();
}

class _CvMaker2State extends State<CvMaker2> {
  File? image;
  final ImagePicker Picker = ImagePicker();
  Future<void> Image_Picker( ImageSource source) async {
    final XFile? Pick_image = await Picker.pickImage(source: source);
    setState(() {
      image = File(Pick_image!.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("my cv"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Column(
        children: [

          Text(widget.name),
          Text(widget.last_name),
          Text(widget.greating_name),
          Text(widget.position_name),


          GestureDetector(onTap: () {
            Image_Picker(ImageSource.camera);
          },
            child: Container(
              child: image != null
                  ? Image.file(image!, fit: BoxFit.cover)   // show captured image
                  : Icon(Icons.camera_alt, size: 50, color: Colors.grey), // placeholder
              height: 200,
              width: 200,
              decoration: BoxDecoration(border: Border.all(color: Colors.red)),

            ),
          )
        ],
      ) ,
    );
    
  }
}
