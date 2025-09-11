import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/splash_screen.dart';

void main(){
  runApp(SharePre());
}
class SharePre extends StatelessWidget {
  const SharePre({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
