import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/provider/show_all_data.dart';
import 'model.dart';

class AddDataPage extends StatefulWidget {
  const AddDataPage({super.key});

  @override
  State<AddDataPage> createState() => _AddDataPageState();
}

class _AddDataPageState extends State<AddDataPage> {
  var Addname=TextEditingController();
  var Addaddress=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AddDataPage",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: Column(
        children: [
          Form(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: Addname,decoration: InputDecoration(hintText: "Enter your name",border: OutlineInputBorder()),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: Addaddress,decoration: InputDecoration(hintText: "Enter your address",border: OutlineInputBorder()),),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(onPressed: () {
                    var name=Addname.text;
                    var add=Addaddress.text;

                    if(name.isNotEmpty || add.isNotEmpty){
                      ModelForm model = ModelForm(Modelname: name, Modeladdress: add);
                      // dataAdd.add(model);

                      Provider.of<ShowProvider>(context,listen: false).addData(model);

                      Navigator.push(context, MaterialPageRoute(builder: (context) => ShowAllData(),));
                    }

                  }, child: Text("Add Data",style: TextStyle(color: Colors.white),),style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent,shape: RoundedRectangleBorder()),)
                ],
              )
          )
        ],
      ),
    );
  }
}


