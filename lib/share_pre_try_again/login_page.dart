import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_try_again/shared_provider.dart';
import 'package:share_pre/share_pre_try_again/sign_up_page.dart';

class LoginScreens extends StatefulWidget {
  const LoginScreens({super.key});

  @override
  State<LoginScreens> createState() => _LoginScreensState();
}

class _LoginScreensState extends State<LoginScreens> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<SharePreference>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Form(
            key: provider.loginForm,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: provider.loginEmailController,decoration: InputDecoration(hintText: "Enter your email",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your email";
                      }
                      return null;
                    },),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                    child: TextFormField(controller: provider.loginPasswordController,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return "Enter your password";
                      }
                      return null;
                    },),
                  ),
                  Row(
                    children: [
                      Text("Don't have an account ?"),
                      TextButton(onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreensPage(),));
                      }, child: Text("Signup"))
                    ],
                  ),
                  ElevatedButton(onPressed: () {
                    provider.getLogin(context);
                  }, child: Text("Login"))
                ],
              )
          )
        ],
      ),
    );
  }
}


