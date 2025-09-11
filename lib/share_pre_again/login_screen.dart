import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_again/authentication_provider.dart';
import 'package:share_pre/share_pre_again/profile_screen.dart';
import 'package:share_pre/share_pre_again/register.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var provide=Provider.of<AuthenticationProvide>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("LoginScreen"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Form(
              child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: TextFormField(controller: provide.Email,decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: TextFormField(controller: provide.Password,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 250),
                  child: TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
                  }, child: Text("Don't have an account ? Register")),
                ),
                SizedBox(
                  height: 10,
                ),
                ElevatedButton(onPressed: () async{
                  var status=await provide.LoginNow();
                  if(status){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));
                  }
                  else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed")));
                  }
                }, child: Text("LoginNow"),style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),)
              ],
          )
          )
        ],
      ),
    );
  }
}
