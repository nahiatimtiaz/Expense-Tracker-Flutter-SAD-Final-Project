import 'package:flutter/material.dart';

class MyButton extends StatelessWidget{
  final String text;
  final void Function()? onTap;
  const MyButton({super.key, required this.text, required this.onTap});
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 60,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 155, 184, 128),
          borderRadius: BorderRadius.circular(40),
          ),
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(text, style: TextStyle(color: Colors.white),),
            Icon(Icons.arrow_forward, color: Colors.white,)
          ],
        ),
      ),
    );
  } 
}