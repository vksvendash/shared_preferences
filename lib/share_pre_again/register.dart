import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_again/authentication_provider.dart';
import 'package:share_pre/share_pre_again/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    var provide=Provider.of<AuthenticationProvide>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("RegisterScreen"),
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
                    child: TextFormField(controller: provide.Name,decoration: InputDecoration(hintText: "Enter your name",border: OutlineInputBorder()),),
                  ),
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
                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                    }, child: Text("You have an account ? Login")),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(onPressed: () async{
                    await provide.registrNow();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));

                  }, child: Text("Register Now"),style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,shape: RoundedRectangleBorder()),)
                ],
              )
          )
        ],
      ),
    );
  }
}

