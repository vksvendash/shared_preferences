import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/share_pre_try_again/shared_provider.dart';

class SignupScreensPage extends StatefulWidget {
  const SignupScreensPage({super.key});

  @override
  State<SignupScreensPage> createState() => _SignupScreensPageState();
}

class _SignupScreensPageState extends State<SignupScreensPage> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<SharePreference>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup Screen"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Form(
            key: provider.signupForm,
              child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: TextFormField(controller: provider.nameController,decoration: InputDecoration(hintText: "Enter your name",border: OutlineInputBorder()),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your name";
                    }
                    return null;
                  },),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: TextFormField(controller: provider.emailController,decoration: InputDecoration(hintText: "Enter your Email",border: OutlineInputBorder()),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your email";
                    }
                    return null;
                  },),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                  child: TextFormField(controller: provider.passwordController,decoration: InputDecoration(hintText: "Enter your password",border: OutlineInputBorder()),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your pass";
                    }
                    return null;
                  },),
                ),
                ElevatedButton(onPressed: () {
                    provider.SetSignup(context);
                }, child: Text("Signup"))
              ],
          )
          )
        ],
      ),
    );
  }
}


