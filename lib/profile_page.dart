import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:share_pre/shared_provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'login_page.dart';
//
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   // var nameData = '';
//   // var emailData = '';
//   //
//   // void getData() async {
//   //   var sharepres = await SharedPreferences.getInstance();
//   //   nameData = sharepres.getString("Name")!;
//   //   emailData = sharepres.getString("Email")!;
//   //   sharepres.setBool("Login_page", true);
//   // }
//
//   @override
//   void initState() {
//     super.initState();
//     getData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var _provider = Provider.of<SharedProvider>(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Profile Page"),
//         centerTitle: true,
//         backgroundColor: Colors.green,
//       ),
//       body: Column(
//         children: [
//           FutureBuilder(
//             future: getData(),
//             builder: (context, snapshot) {
//               var dataNameList = snapshot.data?[0];
//               var dataEmailList = snapshot.data?[1];
//               if (snapshot.hasError) {
//                 return Text(snapshot.error.toString());
//               } else if (snapshot.hasData) {
//                 return Column(
//                   children: [
//                     Text('Name: ${dataNameList.toString()}'),
//                     Text('Email: ${dataEmailList.toString()}'),
//                   ],
//                 );
//               }
//               return Text('data');
//             },
//           ),
//
//           ElevatedButton(
//             onPressed: () {
//               _provider.logOutOnClick(context);
//             },
//             child: Text("LogOut"),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<List<String>> getData() async {
//     var sharedPref = await SharedPreferences.getInstance();
//     var nameGet = sharedPref.getString('Name');
//     var emailGet = sharedPref.getString('Email');
//     sharedPref.setBool('Login_Page', true);
//     List<String> value = [nameGet!, emailGet!];
//     return value;
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text("Profile Page"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
    ));
  }
}
