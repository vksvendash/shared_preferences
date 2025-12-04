import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var emailController=TextEditingController();
  var passController=TextEditingController();
  var loginSign=GlobalKey<FormState>();
  var obsecure=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        children: [
          Form(
            key: loginSign,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: emailController,decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your Email";
                      }
                      return null;
                    },),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: passController,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your Password";
                      }
                      return null;
                    },),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(onPressed: () async{
                    if(loginSign.currentState!.validate()){
                      var sharedPre=await SharedPreferences.getInstance();
                      var emails=sharedPre.getString("Email");
                      var passwords=sharedPre.getString("Password");

                      if(emails==emailController.text && passwords==passController.text){
                          sharedPre.setBool("Login_Status", true);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),));
                      }
                      else{
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Failed!")));
                      }
                    }
                  }, child: Text("Login"),style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,shape: RoundedRectangleBorder()),)
                ],
              )
          )
        ],
      ),
    );
  }
}


