import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model.dart';

class EditDataPage extends StatefulWidget {
  final ModelForm model;
  final int index;

  const EditDataPage({super.key, required this.model, required this.index});

  @override
  State<EditDataPage> createState() => _EditDataPageState();
}

class _EditDataPageState extends State<EditDataPage> {
  late TextEditingController Editname;
  late TextEditingController Editaddress;

  @override
  void initState() {
    super.initState();
    Editname = TextEditingController(text: widget.model.Modelname);
    Editaddress = TextEditingController(text: widget.model.Modeladdress);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("EditDataPage"),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: Column(
        children: [
          Form(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: TextFormField(
                    controller: Editname,
                    decoration: InputDecoration(
                        hintText: "Edit your name",
                        border: OutlineInputBorder()),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: TextFormField(
                    controller: Editaddress,
                    decoration: InputDecoration(
                        hintText: "Edit your address",
                        border: OutlineInputBorder()),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final name = Editname.text;
                    final address = Editaddress.text;

                    if (name.isNotEmpty && address.isNotEmpty) {
                      // dataAdd[widget.index] = ModelForm(
                      //   name: name,
                      //   address: address,
                      // );
                     Provider.of<ShowProvider>(context,listen: false).updateData(widget.index, ModelForm(Modelname: name, Modeladdress: address));

                      Navigator.pop(context);
                    }
                  },
                  child: Text("Update Data"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}















































