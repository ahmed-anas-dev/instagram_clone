import 'package:flutter/material.dart';

class LikesScreen extends StatelessWidget {
  final List love = [
    {
      "img": "assets/aa.png",
      "text": "Karenne liked Your photo. 1h",
      "listtile": "assets/c.png",
    },
    {
      "img": "assets/aaa.png",
      "text": "Kiero_d,zackJohn and 26 others\nliked Your photo.3h",
      "listtile": "assets/c.png",
    },
    {
      "img": "assets/a.png",
      "text": "craig_love mentioned you in a \ncomment:@jacob_w exactly..\n2d",
      "listtile": "assets/rec.png",
    },
  ];
  final List lov = [
    {
      "img": "assets/b.png",
      "text": "martini_rond started\nfollowing you. 3d",
      "tra": "Message",
    },
    {
      "img": "assets/bb.png",
      "text": "maxjacobson started\nfollowing you. 3d",
      "tra": "Message",
    },
    {
      "img": "assets/bbb.png",
      "text": "miss_potter started following\nYoy. 3d",
      "tra": "Follow",
    },
  ];

  final List<Map<String, dynamic>> d = [
    {
      "image": "assets/z.png",
      "txt": "Karennne liked 3 posts. 3h",
      "images": ["assets/c.png", "assets/cc.png", "assets/ccc.png"],
    },
    {
      "image": "assets/zz.png",
      "txt": "Kiero_d,zackjohn and craig_love\nliked joshua_I photo. 3h",
      "images": ["assets/cccc.png"],
    },
    {
      "image": "assets/zzz.png",
      "txt": "Kiero_d, started following\ncraig_love.3h",
      "images":[   
  ],
    },
    {
      "image": "assets/zzzz.png",
      "txt": "craig_love liked 8 posts. 3h",
      "images": [
        "assets/pp.png",
        "assets/ppp.png",
        "assets/e.png",
        "assets/ee.png",
        "assets/eee.png",
        "assets/eeee.png",
        "assets/c.png",
        "assets/cc.png",
        "assets/ccc.png",
        "assets/cccc.png",
        "assets/aaaa.png",
      ],
    },
    {
      "image": "assets/zz.png",
      "txt": "maxjacobson and zackjohn liked\nmis_poster's post. 3h",
      "images": ["assets/c.png"],
    },
    {
      "image": "assets/zz.png",
      "txt": "maxjacobson and craig_love liked\nmartini_rond's post. 3h",
      "images": ["assets/cccc.png"],
    },
    {
      "image": "assets/z.png",
      "txt": "karnnne liked martini_rond's\ncomment:@martini_rond Nice! 3h",
      "images": ["assets/cc.png"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            isScrollable: false,
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: .7, color: Colors.grey),
            ),
            indicatorColor: Colors.black,
            indicatorWeight: .2,
            labelStyle: TextStyle(fontSize: 16),
            tabs: [
              Tab(text: "Following"),
              Tab(text: "You"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              itemCount: d.length,
              itemBuilder: (context, index) {
                final List<String> images = List<String>.from(
                  d[index]["images"],
                );

                return ListTile(
                  leading: Image.asset(d[index]["image"] ?? ""),
                  title: Text(d[index]["txt"] ?? ""),

                  subtitle: images.length > 1
                      ? Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: images.map((img) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Image.asset(img, width: 45, height: 45),
                            );
                          }).toList(),
                        )
                      : null,

                  trailing: images.length == 1
                      ? Image.asset(images[0], width: 45, height: 45)
                      : null,
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text("Follow Requests"),
                    SizedBox(height: 25),
                    Text("     New"),
                    SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: lov.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.all(10),
                          child: ListTile(
                            leading: Image.asset(love[index]["img"]),
                            subtitle: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(love[index]["text"]),
                            ),
                            trailing: Image.asset(love[index]["listtile"]),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 15),
                    Text("     This Week"),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: lov.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.all(10),
                          child: ListTile(
                            leading: Image.asset(lov[index]["img"]),
                            subtitle: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(lov[index]["text"]),
                            ),
                            trailing: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                              ),
                              width: 80,
                              height: 40,
                              child: Text(
                                lov[index]["tra"] ?? "",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
