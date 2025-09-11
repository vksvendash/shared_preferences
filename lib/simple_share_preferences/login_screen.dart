import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/profile_screen.dart';
import 'package:share_pre/simple_share_preferences/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirstLoginScreen extends StatefulWidget {
  const FirstLoginScreen({super.key});

  @override
  State<FirstLoginScreen> createState() => _FirstLoginScreenState();
}

class _FirstLoginScreenState extends State<FirstLoginScreen> {
  var Lemail=TextEditingController();
  var Lpassword=TextEditingController();
  var Lformkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Form(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(keyboardType: TextInputType.text,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => FirstSignupScreen(),));
                  }, child: Text("Don't have an account")),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(onPressed: () async{
                    var sharepre=await SharedPreferences.getInstance();
                    var emailget=sharepre.get("SEmail");
                    var passwordget=sharepre.get("SPassword");
                    if(emailget==Lemail.text && passwordget==Lpassword.text){
                      sharepre.setBool("Login_status", false);

                      Navigator.push(context, MaterialPageRoute(builder: (context) => FirstProfileScreen(),));
                    }

                    else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed")));
                    }
                  }, child: Text("Login Now"),style: ElevatedButton.styleFrom(backgroundColor: Colors.green,shape: RoundedRectangleBorder()),)
                ],
              )
          )
        ],
      ),
    );
  }
}
