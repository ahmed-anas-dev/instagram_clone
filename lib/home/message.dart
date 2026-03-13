import 'package:flutter/material.dart';

class Message extends StatelessWidget {
  final List nn = [
    {
      "im": "assets/a1.png",
      "tit": "joshua_I",
      "sub": "Have a nice day,bro!                               .now",
    },
    {
      "im": "assets/a2.png",
      "tit": "Karnnne",
      "sub": "i heared this is a good movies,s....        .now",
    },
    {
      "im": "assets/a3.png",
      "tit": "martini_rond",
      "sub": "See you on the next meeting                   .15m",
    },
    {
      "im": "assets/a4.png",
      "tit": "andrewww_",
      "sub": "sound good                                              .30m",
    },
    {
      "im": "assets/a5.png",
      "tit": "Kiero_d",
      "sub": "The new design looks cool,b....             .now",
    },
    {
      "im": "assets/a6.png",
      "tit": "maxjacobson",
      "sub": "Thank You,bro!                                           .2h",
    },
    {
      "im": "assets/a7.png",
      "tit": "jamie.franco",
      "sub": "Yeap,i'm going to travel in to...4h              .now",
    },
    {
      "im": "assets/a5.png",
      "tit": "Kiero_d",
      "sub": "The new design looks cool,b....             .now",
    },
    {
      "im": "assets/a2.png",
      "tit": "Karnnne",
      "sub": "i heared this is a good movies,s....        .now",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.chevron_left, size: 30),
            Row(
              //mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 3),
                Text("jacob_w"),
                Icon(Icons.chevron_right),
              ],
            ),
            Icon(Icons.add),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextFormField(
                  decoration: InputDecoration(
                    fillColor: Colors.grey[600],
                    filled: true,
                    hintText: "search",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: nn.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.asset(nn[index]["im"]),
                    title: Text(nn[index]["tit"]),
                    subtitle: Text(
                      nn[index]["sub"],
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: Icon(Icons.camera_alt_outlined, size: 30),
                  );
                },
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, color: Colors.blue, size: 30),
                  Text(
                    "Camera",
                    style: TextStyle(color: Colors.blue, fontSize: 20),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
