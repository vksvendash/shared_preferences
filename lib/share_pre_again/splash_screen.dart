import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_again/authentication_provider.dart';
import 'package:share_pre/share_pre_again/login_screen.dart';
import 'package:share_pre/share_pre_again/profile_screen.dart';
import 'package:share_pre/share_pre_again/register.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    CheckStatus();
  }

  CheckStatus()async{
    var status=await Provider.of<AuthenticationProvide>(context, listen: false).checkLoginStatus();
    Future.delayed(Duration(seconds: 1),(){
      if(status==true){
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => ProfileScreen(),), (route) => false,);
      }
      else{
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(),), (route) => false,);
      }
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircleAvatar(
          radius: 60,
          backgroundColor: Colors.orangeAccent,
        ),
      ),
    );
  }
}



