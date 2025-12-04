import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/login_screen.dart';
import 'package:share_pre/simple_share_preferences/profile_screen.dart';
import 'package:share_pre/simple_share_preferences/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 5),(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Splash Screen"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
  void getAllData(){
    Future.delayed(Duration(seconds: 5),() async {
      var sharePre=await SharedPreferences.getInstance();
      var isLogged=sharePre.getBool("Login_Status");
      if(isLogged==true){
        Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),));
      }
      else{
        Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
      }
    });

  }
}


