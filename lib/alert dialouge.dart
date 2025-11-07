import 'package:flutter/material.dart';
import 'package:practice2/paint.dart';
class alert_dialogue_wiget extends StatefulWidget {
  const alert_dialogue_wiget({super.key});

  @override
  State<alert_dialogue_wiget> createState() => _alert_dialogue_wigetState();
}

class _alert_dialogue_wigetState extends State<alert_dialogue_wiget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alert dialogue"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: IconButton(
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(

                      backgroundColor: Colors.blue[100],
                      title: Column(
                        children: [
                          Text("Waring Alert dialogue\n",style: TextStyle( fontSize: 20,color: Colors.redAccent,fontWeight: FontWeight.bold),),
                          Text("Alert details-1",style: TextStyle(fontSize: 12),),
                          Text("Alert details-2",style: TextStyle(fontSize: 12),),
                          Text("Alert details-3",style: TextStyle(fontSize: 12),),
                          Text("Alert details-4",style: TextStyle(fontSize: 12),),
                          Text("Alert details-5",style: TextStyle(fontSize: 12),),
                        ],
                      ),
                      icon: Icon(Icons.add_alert),
                      iconColor: Colors.red,
                      actions: [

                        ElevatedButton(
                            onPressed: () {


                              Navigator.push(context, MaterialPageRoute(builder: (context) => paint_signature(),));
                            },
                            child: Text("yes")
                        ),
                        ElevatedButton(
                            onPressed: () {

                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Cancled successfully")));
                              Navigator.pop(context);
                            },
                            child: Text("cancel")

                        ),
                      ],


                    );
                  },
              );
            }, 
            icon: Icon(Icons.ads_click)
        ),
      ),
    );
  }
}
