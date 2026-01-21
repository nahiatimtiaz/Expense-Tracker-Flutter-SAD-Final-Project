import 'package:flutter/material.dart';
//import 'package:fproj/auth/auth_gate.dart';
//import 'package:fproj/intro_page.dart';
import 'package:fproj/spash_screen.dart';
//import 'package:fproj/login_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  await Supabase.initialize(
    anonKey: 'sb_publishable_JoN3x7WtIijp3kWfnl32lw_qWw451M8',
    url: 'https://mtpnyioxzmdraqtmdzde.supabase.co',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      //home: IntroPage()
      home: SplashScreen()
      
    );
  }
}