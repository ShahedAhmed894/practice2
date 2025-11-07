import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
class Hive_3 extends StatefulWidget {
  const Hive_3({super.key});

  @override
  State<Hive_3> createState() => _Hive_3State();
}

class _Hive_3State extends State<Hive_3> {
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();
  final Box box = Hive.box("database");// data base declare korlam

  Future<void>  createup () async
  {
    final String data1 = controller1.text.trim();
    final String data2 = controller2.text.trim();

    Map<String,String> newdata = {
      "data1" : data1,
      "data2" : data2,

    };
    await box.add(newdata);
    //index a data na thakle create hobe na, thakle update hobe.....????

    controller1.clear();
    controller2.clear();
    setState(() {

    });

  }
  Future<void> edit_data(int index) async
  {
    final update_data = box.getAt(index) as Map;
    controller1.text = update_data ["data1"];
    controller2.text = update_data ["data2"];
    showDialog(
        context: context,
        builder: (_) =>
            AlertDialog(
              title: Text("edit data"),
              content: Column(
                children: [
                  TextField(
                    controller: controller1,
                  ),
                  TextField(
                    controller: controller2,
                  ),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      controller1.clear();
                      controller2.clear();
                      Navigator.of(context).pop();
                    },
                    child: Text("cancel")
                ),
                TextButton(
                    onPressed: () async {
                      await box.putAt(index, {
                        "data1":controller1.text.trim(),
                        "data2":controller2.text.trim(),
                      }
                      );
                      controller1.clear();
                      controller2.clear();
                      Navigator.of(context).pop();
                    },
                    child: Text("save")
                ),
              ],
            )
    );
  }


  Future<void>  delete_data (int index) async {

    await box.deleteAt(index);
    setState(() {

    });

  }

//alert dialougue add kora lagbe

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Column(
        spacing: 30,
        children: [
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
            controller: controller1,
          ),
          
          DottedBorder(
            child: TextField(
              decoration: InputDecoration(
            
                border: UnderlineInputBorder(
                  borderSide: BorderSide.none
                ),
              ),
              controller: controller2,
            ),
          ),
          ElevatedButton(onPressed: () {
            createup();
          }, child: Text("Submit")),
          Expanded(
            child: ValueListenableBuilder(

              valueListenable: box.listenable(),
              builder: ( context, Box box, _) {
                // if( box.isEmpty )
                //   {
                //     return Center(
                //       child: Text("Data not showed"),
                //     );
                //   }
                // else
                //{
                return ListView.builder(
                  itemCount: box.length,
                  itemBuilder:(context, index) {
                    final data = box.getAt(index) as Map;      //getat er kaj ki ???
                    return ListTile(
                      trailing: IconButton(onPressed: () {
                        delete_data (index);
                      },
                          icon: Icon(Icons.delete)),
                      leading: IconButton(onPressed: () {
                        edit_data(index);
                      }, 
                          icon: Icon(Icons.edit)),
                      title: Text(data['data1']),
                      subtitle: Text(data['data2']),

                    );
                  },
                );
                // }
              },

            ),
          )],
      ),

    );
  }
}