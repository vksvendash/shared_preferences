import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/provider/add_data_page.dart';
import 'model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ShowProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AddDataPage(),
      ),
    );
  }
}

