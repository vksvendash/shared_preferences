import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_data_page.dart';
import 'model.dart';
import 'edit_data_page.dart';

class ShowAllData extends StatefulWidget {
  const ShowAllData({super.key});

  @override
  State<ShowAllData> createState() => _ShowAllDataState();
}

class _ShowAllDataState extends State<ShowAllData> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ShowProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Show All Data",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView.builder(itemCount: provider.dataList.length,
        itemBuilder: (context, index) {
          final item = provider.dataList[index];
          return Card(
            margin: EdgeInsets.all(10),
            color: Colors.orange.shade100,
            child: ListTile(
              title: Text("Name: ${item.Modelname}"),
              subtitle: Text("Address: ${item.Modeladdress}"),
              trailing: SizedBox(
                width: 130,
                child: Row(
                  children: [
                    IconButton(
                      icon:  Icon(Icons.add),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AddDataPage(),),);
                      },
                    ),
                    IconButton(
                      icon:  Icon(Icons.edit),
                      onPressed: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (context) => EditDataPage(model: item, index: index,),),);
                      },
                    ),
                    IconButton(icon:  Icon(Icons.delete),
                      onPressed: () {
                        provider.deleteData(index);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
