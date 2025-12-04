
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_try_again/shared_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePages extends StatefulWidget {
  const ProfilePages({super.key});

  @override
  State<ProfilePages> createState() => _ProfilePagesState();
}

class _ProfilePagesState extends State<ProfilePages> {
  // var email="";
  //
  // void getData()async{
  //   var sharePre=await SharedPreferences.getInstance();
  //   email=sharePre.getString("Email")!;
  //   setState(() {
  //
  //   });
  // }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<SharePreference>(context,listen: false).showEmail();
  }
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<SharePreference>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Screen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Text("Email : ${provider.email ?? ""}"),
          ElevatedButton(onPressed: () {
            provider.logout(context);
          }, child: Text("logout"))
        ],
      ),
    );
  }
}





