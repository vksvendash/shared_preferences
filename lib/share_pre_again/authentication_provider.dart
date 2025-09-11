import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationProvide with ChangeNotifier{

  var Name=TextEditingController();
  var Email=TextEditingController();
  var Password=TextEditingController();

  var name="";
  var email="";

  Future<bool> checkLoginStatus()async{
    var sharepre=await SharedPreferences.getInstance();
    var status=sharepre.getBool("Login_Status");
    return status??false;
  }

  getprofile()async{
    var sharepre=await SharedPreferences.getInstance();
    name=sharepre.getString("name_key")??"";
    email=sharepre.getString("email_key")??"";
  }

  Future<bool> LoginNow()async{
    var sharepre=await SharedPreferences.getInstance();
    name=sharepre.getString("name_key")??"";
    email=sharepre.getString("email_key")??"";
    var password=sharepre.getString("password_key")??"";
    if(email==Email.text.toString() && password==Password.text.toString()){
      sharepre.setBool("Login_Status", true);
      return true;

    }
    else{
      return false;
    }
  }
  registrNow()async{
    var sharepre=await SharedPreferences.getInstance();
    sharepre.setString("name_key", Name.text.toString());
    sharepre.setString("email_key", Email.text.toString());
    sharepre.setString("password_key", Password.text.toString());
  }
}
