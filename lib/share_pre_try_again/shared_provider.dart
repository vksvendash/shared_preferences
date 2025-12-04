import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:share_pre/share_pre_try_again/profile_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class SharePreference with ChangeNotifier{
   var nameController=TextEditingController();
   var emailController=TextEditingController();
   var passwordController=TextEditingController();
   var signupForm=GlobalKey<FormState>();

   var loginEmailController=TextEditingController();
   var loginPasswordController=TextEditingController();
   var loginForm=GlobalKey<FormState>();

    var email="";

   SetSignup(BuildContext context)async{
     if(signupForm.currentState!.validate()){
       var SharedPre=await SharedPreferences.getInstance();
       SharedPre.setString("Name", nameController.text);
       SharedPre.setString("Email", emailController.text);
       SharedPre.setString("Password", passwordController.text);

       Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreens(),));
     }
   }

   getLogin(BuildContext context)async{
     if(loginForm.currentState!.validate()){
       var sharePre=await SharedPreferences.getInstance();
       var email= sharePre.getString("Email");
       var pass= sharePre.getString("Password");

       if(email==loginEmailController.text && pass==loginPasswordController.text){
         sharePre.setBool("Login_Status", true);
         Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePages(),));
       }
       else{
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed!")));
       }
     }
   }

   showEmail()async{
     var sharedPre=await SharedPreferences.getInstance();
     sharedPre.getString("Email");
     notifyListeners();
   }

   logout(BuildContext context)async{
     var sharedPre=await SharedPreferences.getInstance();
    await sharedPre.setBool("Login_Status", false);

     Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreens(),));
   }

}



