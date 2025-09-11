import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_again/authentication_provider.dart';
import 'package:share_pre/share_pre_again/splash_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => AuthenticationProvide(),)
    ],child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    ),);
  }
}
