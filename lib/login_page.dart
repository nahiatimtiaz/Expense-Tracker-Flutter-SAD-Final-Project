
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fproj/auth/auth_service.dart';
import 'package:fproj/register_page.dart';
import 'package:fproj/widgets/input_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget{
  const LoginPage ({super.key});
  
  @override
  State<StatefulWidget> createState() => _LoginPageState();

}

class _LoginPageState extends State<LoginPage>{

  final authService = AuthService();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  String? errorText;

  final _formkey = GlobalKey<FormState>();


//when login button is pressed
  void login()async{
    //final name = _nameController.text;
    final email = _emailController.text;
    final password = _passController.text;

    //attempt login
    try{
      await authService.signInWithEmailPassword(email, password);

    }catch(e){
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    } 
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color.fromARGB(255, 206, 225, 188),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView( // prevents overflow
          child: Column(
            children: [
              Center(
                child: Lottie.asset(
                  'assets/Revenue.json',
                  width: 150
                ),
              ),
              Text("Ledgerly", style: GoogleFonts.dmSerifDisplay(fontSize: 40),),
              const SizedBox(height: 10),
              Text(
                "Welcome back!",
                style: GoogleFonts.dmSerifDisplay(color: const Color.fromARGB(255, 0, 0, 0)),
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 350,
                width: 400,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Form(
                      key: _formkey,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            SizedBox(height: 20,),
                                      
                            InputField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              label: "Email",
                              hint: "What's your email?",
                              errorText: errorText,
                              icon: Icons.email,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Field is empty";
                                }
                                
                                return null;
                              },
                            ),
                            
                            const SizedBox(height: 20),
                                        
                            InputField(
                              controller: _passController,
                              keyboardType: TextInputType.visiblePassword,
                              label: "Password",
                              hint: "Enter password",
                              errorText: errorText,
                              icon: Icons.lock,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Field is empty";
                                }
                                
                                return null;
                              },
                            ),
                            SizedBox(height: 30,),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                elevation: 5
                              ),
                              onPressed: login, 
                              child: Text("Log in")
                              )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),  
              ),
              SizedBox(height: 5,),
              GestureDetector(
              onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (context)=> const RegisterPage())),
              child: Text("Don't have an account? Sign Up!")
              )
            ],
          ),
        ),
      ),
    ),
  );
}
}