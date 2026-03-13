import 'package:flutter/material.dart';

class Stories extends StatelessWidget {
 final List<Map> Story=[
    {
      "img":"assets/Inner Oval.png",
      "text":"Your Story",
    } ,
        {
      "img":"assets/Inner Oval (1).png",
      "text":"Karennne",
    },   {
      "img":"assets/Inner Oval (2).png",
      "text":"zacKjohn",
    } ,  {
      "img":"assets/Inner Oval (3).png",
      "text":"Kieron_d",
    } ,  {
      "img":"assets/Inner Oval (4).png",
      "text":"craig_Din",
    } ,
    {
      "img":"assets/Inner Oval (1).png",
      "text":"Karennne",
    },  



    
  ];


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount:Story.length ,
      itemBuilder: (context,index){
        return Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Image.asset(Story[index]["img"]),
              SizedBox(height: 10,),
              Text(Story[index]["text"])
            ],
          ),
        );

    });
  }
}