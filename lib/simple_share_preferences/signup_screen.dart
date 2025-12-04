import 'package:flutter/material.dart';
import 'package:share_pre/simple_share_preferences/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  var name=TextEditingController();
  var email=TextEditingController();
  var password=TextEditingController();
  var obsecure=true;
  var sign=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup Screen"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        children: [
          Form(
            key: sign,
              child: Column(
            children: [
              Padding(
            padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
            child: TextFormField(controller: name,decoration: InputDecoration(hintText: "Enter your name",border: OutlineInputBorder()),
            validator: (value) {
              if(value==null || value.isEmpty){
                return "Enter your name";
              }
              return null;
            },),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
            child: TextFormField(controller: email,decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),
            validator: (value) {
              if(value==null || value.isEmpty){
                return "Enter your email";
              }
              return null;
            },),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
            child: TextFormField(obscureText: obsecure,controller: password,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder(),prefixIcon: Icon(Icons.lock),suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  obsecure=!obsecure;
                });
              },
              child: obsecure ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
            )),
            validator: (value) {
              if(value==null || value.isEmpty){
                return "Enter your password";
              }
              return null;
            },),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: () async{
            if(sign.currentState!.validate()){
              var sharePre=await SharedPreferences.getInstance();
              sharePre.setString("Name", name.text);
              sharePre.setString("Email", email.text);
              sharePre.setString("Password", password.text);

              Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
            }

          }, child: Text("Register now"),style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,shape: RoundedRectangleBorder()),),
            ],
              ))
        ],
      ),
    );
  }
}


