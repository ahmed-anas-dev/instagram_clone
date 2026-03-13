import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/contain_component.dart';

class SearchScreen extends StatelessWidget {
  final List img = [
    "assets/11.png",
    "assets/12.png",
    "assets/13.png",
    "assets/14.png",
    "assets/15.png",
    "assets/16.png",
    "assets/17.png",
    "assets/18.png",
    "assets/19.png",
    "assets/20.png",
  ];

  @override
  Widget build(BuildContext context) {
    final double hei = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: hei * .06),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          fillColor: Colors.grey[1000],
                          filled: true,
                          hintText: "Search",

                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Image.asset("assets/888.png"),
                  ],
                ),
              ),
              SizedBox(height: 15),
              SizedBox(height: hei * 0.05, child: ContainComponent()),
              SizedBox(height: 8),
              GridView.builder(
                itemCount: img.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1,
                ),

                itemBuilder: (context, index) {
                  return Image.asset(img[index], fit: BoxFit.cover);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
