import 'package:flutter/material.dart';

class ContainComponent extends StatelessWidget {
 final List tex=["IGTV","Shop","Style","Sports","Auto"];

  @override
  Widget build(BuildContext context) {
    double wid=MediaQuery.of(context).size.width;
    
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tex.length,
        itemBuilder: (context,index){
        return Container(
          margin: EdgeInsets.only(right: 10),
          alignment: Alignment.center,
          width: wid*.16,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(tex[index],style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),
        );
      
      }),
    );
  }
}