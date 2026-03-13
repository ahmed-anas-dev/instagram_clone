import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/text_logo.dart';
import 'package:flutter_application_1/features/auth/view/auth_login.dart';

class SplachScreen extends StatelessWidget {
   SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double hei=MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          
          children: [
            SizedBox(height: hei*.2,),
            Image.asset("assets/Instagram Logo.png"),
            SizedBox(height: hei*.02,),
            Image.asset("assets/Oval.png"),
            SizedBox(height: 10,),
            Text("jacob_w"),
            SizedBox(height: 20,),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_)=>AuthLogin()));

              },
              child: TextLogo()),
            SizedBox(height:30,),
            Text("Switch accounts",style: TextStyle(color: Colors.blue),),
            SizedBox(height: hei*.3,),
            Text("Don't have an account? Sign up.")

            




          
        
        ],),
      ),
    );
  }
}