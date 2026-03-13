import 'package:flutter/material.dart';
import 'package:flutter_application_1/home/add_screen.dart';
import 'package:flutter_application_1/home/home_screeen.dart';
import 'package:flutter_application_1/home/likes_screen.dart';
import 'package:flutter_application_1/home/profile_screen.dart';
import 'package:flutter_application_1/home/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
      int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    List<Widget>screen=[
      HomeScreeen(),
      SearchScreen(),
      AddScreen(),
      LikesScreen(),
      ProfileScreen(),

    ];
    return Scaffold(
      body: screen[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.grey,
        
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        onTap: (value) {
          setState(() {
            currentIndex=value;
          });
        },
        items:[
          BottomNavigationBarItem(icon: Icon(Icons.home,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add_box,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person,),label: ""),


        ] 
      
      ),
    );
  }
}
