import 'package:flutter/material.dart';

class TextLogo extends StatelessWidget {
   const TextLogo({super.key});

  @override
  Widget build(BuildContext context) {
        double hei=MediaQuery.of(context).size.height;


   return Container(
    alignment: Alignment.center,
    height:hei*.06,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(10),
    ),child: Text("Log in"),
   );
    
  }
}