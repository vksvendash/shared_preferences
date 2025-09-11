// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:share_pre/login_page.dart';
// import 'package:share_pre/shared_provider.dart';
//
// class SignUpPage extends StatefulWidget {
//   const SignUpPage({super.key});
//
//   @override
//   State<SignUpPage> createState() => _SignUpPageState();
// }
//
// class _SignUpPageState extends State<SignUpPage> {
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<SharedProvider>(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("SignUp Page"),
//         centerTitle: true,
//         backgroundColor: Colors.green,
//       ),
//       body: Column(
//         children: [
//           Form(
//             key: provider.signUpFormKey,
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
//                   child: TextFormField(
//                     controller: provider.signUpName,
//                     decoration: InputDecoration(
//                       hintText: "Enter your name",
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Enter your name";
//                       }
//                       return null;
//                     },
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
//                   child: TextFormField(
//                     controller: provider.signUpEmail,
//                     decoration: InputDecoration(
//                       hintText: "Enter your email",
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Enter your email";
//                       }
//                       return null;
//                     },
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
//                     child: TextFormField(
//                       controller: provider.signUpPassword,
//                       decoration: InputDecoration(filled: true,fillColor: Colors.green,
//                         hintText: "Enter your password",
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Enter your password";
//                         }
//                         return null;
//                       },
//                     ),
//
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Text("Dont'have an account"),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => LoginPage()),
//                         );
//                       },
//                       child: Text("Login"),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     provider.signUpOnClick(context);
//                   },
//                   child: Text("SignUp"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     shape: RoundedRectangleBorder(),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_pre/login_page.dart';
import 'package:share_pre/shared_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SignUpProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("SignUpScreen"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Form(
            key: provider.SignFormKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: TextFormField(
                    controller: provider.SignupNameController,
                    decoration: InputDecoration(
                      hintText: "Enter your name",
                      border: OutlineInputBorder(),
                    ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your name";
                    }
                    return null;
                  },),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: TextFormField(
                    controller: provider.SignupEmailController,
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      border: OutlineInputBorder(),
                    ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your email";
                    }
                    return null;
                  },),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: TextFormField(
                    controller: provider.SignupPasswordController,
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                      border: OutlineInputBorder(),
                    ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter your password";
                    }
                    return null;
                  },),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 30),
                  child: Row(
                    children: [
                      Text("you have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text("Login Now"),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    provider.SignupOnClick(context);
                  },
                  child: Text("Register Now"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
