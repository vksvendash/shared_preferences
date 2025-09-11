// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:share_pre/profile_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login_page.dart';
//
// class SharedProvider with ChangeNotifier {
//   var signUpName = TextEditingController();
//   var signUpEmail = TextEditingController();
//   var signUpPassword = TextEditingController();
//   var signUpFormKey = GlobalKey<FormState>();
//
//   var loginEmailController = TextEditingController();
//   var loginPassController = TextEditingController();
//   var loginForm = GlobalKey<FormState>();
//
//   void signUpOnClick(BuildContext context) async {
//     if (signUpFormKey.currentState!.validate()) {
//       var sharePref = await SharedPreferences.getInstance();
//       sharePref.setString("Name", signUpName.text);
//       sharePref.setString("Email", signUpEmail.text);
//       sharePref.setString("password", signUpPassword.text);
//
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => ProfilePage()),
//       );
//       notifyListeners();
//     }
//   }
//
//   void loginOnClick(BuildContext context) async {
//     if (loginForm.currentState!.validate()) {
//       var sharedPref = await SharedPreferences.getInstance();
//       var emailGet = sharedPref.getString("Email");
//       var passwordGet = sharedPref.getString("password");
//
//       if (emailGet == loginEmailController.text &&
//           passwordGet == loginPassController.text) {
//         sharedPref.setBool("Login_page", true);
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ProfilePage()),
//         );
//       }
//       notifyListeners();
//     } else {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Login Failed!')));
//     }
//   }
//
//   void logOutOnClick(BuildContext context) async {
//     var sharepre = await SharedPreferences.getInstance();
//     sharepre.setBool("Login_Page", false);
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => LoginPage()),
//     );
//     notifyListeners();
//   }
// }


import 'package:flutter/material.dart';
import 'package:share_pre/login_page.dart';
import 'package:share_pre/profile_page.dart';
import 'package:share_pre/share_pre_again/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpProvider with ChangeNotifier{
  var SignupNameController=TextEditingController();
  var SignupEmailController=TextEditingController();
  var SignupPasswordController=TextEditingController();
  var SignFormKey=GlobalKey<FormState>();


  var LoginEmailController=TextEditingController();
  var LoginPasswordController=TextEditingController();
  var LoginFormKey=GlobalKey<FormState>();

  void SignupOnClick(BuildContext context)async{
   if(SignFormKey.currentState!.validate()){
     var sharedpre=await SharedPreferences.getInstance();
     sharedpre.setString("name", SignupNameController.text);
     sharedpre.setString("email", SignupEmailController.text);
     sharedpre.setString("password", SignupPasswordController.text);

     Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
     notifyListeners();
   }
  }

 void LoginOnClick(BuildContext context)async{
      var sharedPre = await SharedPreferences.getInstance();
      var logEmail = sharedPre.getString("email");
      var logPass = sharedPre.getString("password");

      if (logEmail == LoginEmailController.text &&
          logPass == LoginPasswordController.text) {
        sharedPre.setBool("Login_Status", true);
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => ProfilePage(),));
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Failed")));
      }

    }
    }