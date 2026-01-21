import 'package:flutter/material.dart';
import 'package:fproj/auth/auth_service.dart';
import 'package:fproj/login_page.dart';
import 'package:fproj/widgets/input_field.dart';
import 'package:google_fonts/google_fonts.dart';


class RegisterPage extends StatefulWidget{
  const RegisterPage({super.key});
  
  @override
  State<StatefulWidget> createState() => _RegisterPageState();

}

class _RegisterPageState extends State<RegisterPage>{

  final authService = AuthService();

  final TextEditingController _nameController =TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _cPassController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  bool _isloading = false;

  String? errorText;

  //signup button pressed
  void signUp() async{
    
    final email = _emailController.text;
    final password = _passController.text;
    final cpassword = _cPassController.text;

    if (password!=cpassword){
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Passwords don't match")));
      return;
    }
    
    try{
      await authService.signUpWithEmailPassword(email, password);
      Navigator.pop(context);
    }catch(e){
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text("Error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: const Color.fromARGB(255, 117, 139, 97),
      
    backgroundColor: const Color.fromARGB(255, 156, 172, 141),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView( // prevents overflow
          child: Column(
            children: [
              const SizedBox(height: 50),
               Image.asset("assets/rich.png", scale: 5,),
              const SizedBox(height: 20),
              Text(
                "Ledgerly",
                style: GoogleFonts.dmSerifDisplay(color: const Color.fromARGB(255, 255, 247, 247), fontSize: 30),
              ),
              const SizedBox(height: 30),

              SizedBox(
                height: 450,
                width: 500,
                child: Card(
                  color: const Color.fromARGB(255, 246, 244, 221),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formkey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        children: [
                          Text("Fill out your information", style: GoogleFonts.dmSerifDisplay(),),
                          SizedBox(height: 15,),
                          InputField(
                            controller: _nameController,
                            keyboardType: TextInputType.name,
                            label: "Name",
                            hint: "Enter your name",
                            errorText: errorText,
                            icon: Icons.person,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Enter name";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                
                          InputField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            label: "Email",
                            hint: "What's your email?",
                            errorText: errorText,
                            icon: Icons.email,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Enter email";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                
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
                              if(value.length<8){
                                return "Length must be more than 8";
                              }
                              if(!RegExp(r'^(?=.*[0-9])(?=.*[a-z])(?=.*[!@#$%^&*]).{8,}$').hasMatch(value)){
                                return "Enter a strong password!";
                              }
                              return null;
                            },
                            
                          ),
                          SizedBox(height: 15,),
                          InputField(
                            controller: _cPassController,
                            keyboardType: TextInputType.visiblePassword,
                            label: "Confirm Password",
                            hint: "Re - enter password",
                            errorText: errorText,
                            icon: Icons.lock,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is empty";
                              }
                              if(_passController.text != _cPassController.text){
                                return "Password and confirm password don't match!";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15,),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              elevation: 5
                            ),
                            onPressed: signUp,
                            child: _isloading? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2,)
                            ):
                            Text("Register")
                            ),
                            SizedBox(height: 10,),
                        GestureDetector(
                          onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (context)=> const LoginPage())),
                          child: Text("Already have an account? Log In!")
                        )
                        ],
                        
                      ),
                    ),
                  ),
                ),  
              ),
              SizedBox(height: 5,),
            ],
          ),
        ),
      ),
    ),
    );
    
  }

}