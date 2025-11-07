import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
class paint_signature extends StatefulWidget {
  const paint_signature({super.key});

  @override
  State<paint_signature> createState() => _paint_signatureState();
}

class _paint_signatureState extends State<paint_signature> {

  final SignatureController signatureController = SignatureController(
    penStrokeWidth: 10,
    exportBackgroundColor: Colors.black,
    penColor: Colors.white,



  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("paint signature"),
        centerTitle: true,
        leading: IconButton(onPressed: () {
          signatureController.clear();
        }, icon: Icon(Icons.cancel)),
      ),
      body:Signature(controller: signatureController,

      backgroundColor: Colors.black,




      ),





    );
  }
}
