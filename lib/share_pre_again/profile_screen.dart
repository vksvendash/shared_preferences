import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_again/authentication_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    
    super.initState();

    Provider.of<AuthenticationProvide>(context,listen: false).getprofile();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Consumer<AuthenticationProvide>(builder: (context, value, child) {
            return Text("Name :${value.name}");
          },),

          Consumer<AuthenticationProvide>(builder: (context, value, child) {
            return Text("Email : ${value.email}");
          },)
        ],
      ),
    );
  }
}
