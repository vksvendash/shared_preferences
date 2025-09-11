// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:share_pre/shared_provider.dart';
// import 'package:share_pre/sign_up_page.dart';
//
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   @override
//   Widget build(BuildContext context) {
//     var _provider = Provider.of<SharedProvider>(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Login Page"),
//         centerTitle: true,
//         backgroundColor: Colors.green,
//       ),
//       body: Column(
//         children: [
//           Form(
//             key: _provider.loginForm,
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
//                   child: TextFormField(
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Enter your email";
//                       }
//                       return null;
//                     },
//                     controller: _provider.loginEmailController,
//                     decoration: InputDecoration(
//                       prefixIcon: Icon(Icons.no_encryption_gmailerrorred,color: Colors.red,),
//                       hintText: "Enter your email",
//                       border: OutlineInputBorder(),
//
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
//                   child: TextFormField(
//                     controller: _provider.loginPassController,
//                     decoration: InputDecoration(
//                       hintText: "Enter your password",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Text("you have an account"),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => SignUpPage()),
//                         );
//                       },
//                       child: Text("Signup"),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     _provider.loginOnClick(context);
//                   },
//                   child: Text("Login"),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/shared_provider.dart';
import 'package:share_pre/sign_up_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<SignUpProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Login screen'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
         Form(
           key: provider.LoginFormKey,
             child: Column(
               children: [
                 Padding(
                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                   child: TextFormField(controller: provider.LoginEmailController,
                     decoration: InputDecoration(
                       hintText: "Enter your email",
                       border: OutlineInputBorder(),
                     ),
                   validator: (value) {
                     if(value==null || value.isEmpty){
                       return "enter your email";
                     }
                     return null;
                   },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                   child: TextFormField(controller: provider.LoginPasswordController,obscureText: true,
                     decoration: InputDecoration(
                       hintText: "Enter your pass",
                       border: OutlineInputBorder(),),
                   validator: (value) {
                     if(value==null || value.isEmpty){
                       return "enter your pass";
                     }
                     return null;
                   },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 30, top: 10),
                   child: Row(
                     children: [
                       Text("Don't have an account?"),
                       TextButton(onPressed: () {
                         Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
                       }, child: Text("Register Now")),
                     ],
                   ),
                 ),
                 ElevatedButton(onPressed: () {
                  if(provider.LoginFormKey.currentState!.validate()){
                    provider.LoginOnClick(context);
                  }
                 }, child: Text("Login Now"),style: ElevatedButton.styleFrom(backgroundColor: Colors.green,shape: RoundedRectangleBorder()),)
               ],
             ))
        ],
      ),
    );
  }
}
