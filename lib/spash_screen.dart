import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fproj/intro_page.dart';
//import 'package:fproj/login_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen>{
  Timer? _timer;
  @override
  void initState(){
    super.initState();
    _timer = Timer(const Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=> const IntroPage()));
    })
    ;
  }
  void dispose(){
    super.dispose();
    _timer?.cancel();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 206, 225, 188),
      body: 
      Center(        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/Revenue.json',
              width: 200,
              height: 200,
              repeat: true,
            ),
            Text("Ledgerly", style: GoogleFonts.dmSerifDisplay(fontSize: 40),)
          ],
        ),
      ),
    );
  }
  
}