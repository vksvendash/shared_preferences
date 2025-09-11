// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:share_pre/login_page.dart';
// import 'package:share_pre/profile_page.dart';
// import 'package:share_pre/sign_up_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     getAllDtaa();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: CircleAvatar(radius: 60, backgroundColor: Colors.green),
//       ),
//     );
//   }
//
//   void getAllDtaa() {
//     Timer(Duration(seconds: 3), () async {
//       var sharepre = await SharedPreferences.getInstance();
//       var isLogged = sharepre.getBool("Login_Page");
//       if (isLogged == true) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ProfilePage()),
//         );
//       } else {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => LoginPage()),
//         );
//       }
//     });
//   }
// }


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_pre/login_page.dart';
import 'package:share_pre/profile_page.dart';
import 'package:share_pre/sign_up_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreens extends StatefulWidget {
  const SplashScreens({super.key});

  @override
  State<SplashScreens> createState() => _SplashScreensState();
}

class _SplashScreensState extends State<SplashScreens> {
 @override
  void initState() {
   getSplashData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircleAvatar(
          radius: 60,
          backgroundColor: Colors.green,
          child: Column(

            children: [
              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: CircularProgressIndicator(),
              )
            ],
          ),
        ),

      ),
    );
  }

 void getSplashData()async{
    var sharedPre=await SharedPreferences.getInstance();
    var isLogged=sharedPre.getBool("Login_Status");

    Future.delayed(Duration(seconds: 5),(){
      if(isLogged==true){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage(),));
      }
      else{
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
      }
    });
  }
}

