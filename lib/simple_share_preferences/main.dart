import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_pre/provider/main.dart';
import 'package:share_pre/simple_share_preferences/splash_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}



