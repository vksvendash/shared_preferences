import 'package:flutter/material.dart';
import 'package:share_pre/share_pre_again/login_screen.dart';
import 'package:share_pre/simple_share_preferences/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirstSignupScreen extends StatefulWidget {
  const FirstSignupScreen({super.key});

  @override
  State<FirstSignupScreen> createState() => _FirstSignupScreenState();
}

class _FirstSignupScreenState extends State<FirstSignupScreen> {
  var Sname=TextEditingController();
  var Semail=TextEditingController();
  var Spassword=TextEditingController();
  var Sformkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup Screen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Form(
            key: Sformkey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: Sname,decoration: InputDecoration(hintText: "Enter your name",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your name";
                      }
                      return null;
                    },),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: Semail,decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "ENter your email";
                      }
                      return null;
                    },),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(keyboardType: TextInputType.text,controller: Spassword,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your password";
                      }
                      return null;
                    },),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  }, child: Text("You have an account ? Login Now")),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(onPressed: () async{
                    if(Sformkey.currentState!.validate()){
                      var sharePre=await SharedPreferences.getInstance();
                      sharePre.setString("SName", Sname.text);
                      sharePre.setString("SEmail", Semail.text);
                      sharePre.setString("Spassword", Spassword.text);

                      Navigator.push(context, MaterialPageRoute(builder: (context) => FirstProfileScreen(),));
                    }
                  }, child: Text("Signup Now"),style: ElevatedButton.styleFrom(backgroundColor: Colors.green,shape: RoundedRectangleBorder()),)
                ],
              )
          )
        ],
      ),
    );
  }
}
