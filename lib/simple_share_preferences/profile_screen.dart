import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  var email="";

 void getData()async{
    var sharedPre=await SharedPreferences.getInstance();
    email=sharedPre.getString("Email")!;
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
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        children: [
          Text("email: $email"),

          ElevatedButton(onPressed: () async{
            var sharePre=await SharedPreferences.getInstance();
            sharePre.setBool("Login_Status", false);
            Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
          }, child: Text("Logout"),style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,shape: RoundedRectangleBorder()),)
        ],
      ),
    );
  }
}
