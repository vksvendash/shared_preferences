import 'package:flutter/material.dart';
import 'package:share_pre/share_pre_again/login_screen.dart';
import 'package:share_pre/simple_share_preferences/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirstProfileScreen extends StatefulWidget {
  const FirstProfileScreen({super.key});

  @override
  State<FirstProfileScreen> createState() => _FirstProfileScreenState();
}

class _FirstProfileScreenState extends State<FirstProfileScreen> {
  var getname="";
  var getemail="";

  void getData()async{
    var sharepre=await SharedPreferences.getInstance();
    getname=sharepre.getString("SName")!;
    getemail=sharepre.getString("SEmail")!;
    sharepre.setBool("Login_status", true);
    setState(() {

    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Screen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Text("Name: ${getname}"),
          Text("Email: ${getemail}"),
          SizedBox(
            height: 20,
            width: 50,
          ),
          ElevatedButton(onPressed: () async{
            var sharepre=await SharedPreferences.getInstance();
            sharepre.setBool("Login_status", false);

            Navigator.push(context, MaterialPageRoute(builder: (context) => FirstLoginScreen(),));
          }, child: Text("Logout"),style: ElevatedButton.styleFrom(backgroundColor: Colors.green,shape: RoundedRectangleBorder()),)
        ],
      ),
    );
  }
}
