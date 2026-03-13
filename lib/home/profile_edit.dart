import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/splach_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileEdit extends StatelessWidget {
  const ProfileEdit({super.key});

  @override
  Widget build(BuildContext context) {
    double hei=MediaQuery.of(context).size.height;
        double wid=MediaQuery.of(context).size.width;


    return SafeArea(
      child: Scaffold(appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Text("Cancel"),
          Text("Edit Profile"),
          Text("Done",style: TextStyle(color: Colors.blue),)
        ],),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Center(child: Image.asset("assets/anas.png")),
          SizedBox(height: 20,),
          Center(child: Text("Change Profile Photo",style: TextStyle(color: Colors.blue),)),
         SizedBox(height: hei*.03,),
          Row(
            children: [
            Text("Name"),
            SizedBox(width: wid*.2,),
            Text("Jacop West")
            
          ],),
          SizedBox(height: 20,),
            Row(children: [
            Text("Username"),
            SizedBox(width: wid*.14,),
            Text("jacop_W")
            
          ],),
                    SizedBox(height: 20,),

            Row(children: [
            Text("Website"),
            SizedBox(width: wid*.17,),
            Text("Website")
            
          ],),
                    SizedBox(height: 20,),

            FittedBox(
              child: Row(children: [
              Text("Bio"),
              SizedBox(width: wid*.22,),
              Text("Digital goodies designer @pixsellz\nEverything is designed.")
              
                        ],),
            ),
          SizedBox(height: 20,),
          Text("Switch to Professional Account",style: TextStyle(color: Colors.blue),),
          SizedBox(height: 20,),
          Text("Private Information"),

          SizedBox(height: 20,),
           Row(children: [
            Text("Email"),
            SizedBox(width: wid*.17,),
            Text("jacob.west@gmail.com")
            
          ],),
          SizedBox(height: 20,),
           Row(children: [
            Text("Phone"),
            SizedBox(width: wid*.17,),
            Text("01287456723")
            
          ],),
          SizedBox(height: 20,),
           Row(children: [
            Text("Gender"),
            SizedBox(width: wid*.17,),
            Text("Male")
            
          ],),
          SizedBox(height: hei*0.05,),
          GestureDetector(
            onTap: () {
              context.read<AuthCubit>().logOut();
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_)=>SplachScreen()),(route)=>false);
            },
            child: Container(
                alignment: Alignment.center,
                height:hei*.06,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),child: Text("Log Out"),
               ),
          )


        
        ],),
      ),
      ),
    );
  }
}