import 'package:flutter/material.dart';
import 'package:fproj/auth/auth_gate.dart';
import 'package:fproj/button.dart';
//import 'package:fproj/login_page.dart';
import 'package:google_fonts/google_fonts.dart';

class IntroPage extends StatelessWidget{
  const IntroPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 117, 139, 97),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        
        child: Column(
          children: [
            SizedBox(height: 50,),
            Text("Ledgerly", style: GoogleFonts.dmSerifDisplay(fontSize: 32, color: Colors.white),),
            const SizedBox(height: 40,),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(50),
              child: Image.asset("assets/luxury.png", scale: 3,),
              ),
            ),
            SizedBox(height: 50,),
            Text("WHERE EVERY TAKA COUNTS", style: GoogleFonts.dmSerifDisplay(color: Colors.white, fontSize: 35),),
            Text("Track your finances on the go anywhere anytime" , style: GoogleFonts.dmSerifDisplay(color: const Color.fromARGB(255, 243, 239, 239)),),
            const SizedBox(height: 20,),
            MyButton(text: "Get Started", onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => AuthGate())
              );
            } ,)
          ],
        ),
      
      ),
    );
  }

}
