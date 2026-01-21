// import 'package:flutter/material.dart';
// import 'package:fproj/auth/auth_service.dart';

// class ProfilePage extends StatefulWidget{
//   const ProfilePage({super.key});

//   @override
//   State<StatefulWidget> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage>{
//   final authService = AuthService();
//   void logOut() async{
//     await authService.signOut();
//   }
//   @override
//   Widget build(BuildContext context) {
//    return Scaffold(
//     appBar: AppBar(
//       title: Text("Profile"),
//       centerTitle: true,
//       actions: [
//         IconButton(
//           onPressed: logOut, 
//           icon: Icon(Icons.logout)
//           )
//       ],
//     ),
//    );
//   }
// }
