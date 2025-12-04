import 'package:flutter/material.dart';
import 'package:share_pre/share_pre_try_again/profile_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class SplashScreens extends StatefulWidget {
  const SplashScreens({super.key});

  @override
  State<SplashScreens> createState() => _SplashScreensState();
}

class _SplashScreensState extends State<SplashScreens> {
  @override
  void initState() {
    super.initState();
    getAllData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Splash Screen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(
         child: CircleAvatar(
           radius: 60,
           backgroundColor: Colors.green,
         ),
      ),
    );
  }
  void getAllData(){
    Future.delayed(Duration(seconds: 3),()async{
      var SharedPre=await SharedPreferences.getInstance();
      var isLogged=SharedPre.getBool("Login_Status");
      if(isLogged==true){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePages(),));
      }
      else{
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreens(),));
      }
    });
  }
}

