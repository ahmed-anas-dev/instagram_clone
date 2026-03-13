import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/home/profile_edit.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<String> userImages = [];
  final List nnn = [
    {"img": "assets/ttt.png", "text": "New"},
    {"img": "assets/ii.png", "text": "Friends"},
    {"img": "assets/iii.png", "text": "Design"},
    {"img": "assets/tt.png", "text": "Sport"},
  ];

  @override
  void initState() {
    super.initState();
    fetchUserPosts();
  }

  Future<void> fetchUserPosts() async {
    try {
      var posts = await FirebaseFirestore.instance
          .collection("posts")
          .where("userId", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .get();

      setState(() {
        userImages = posts.docs
            .map((doc) => doc["postImage"] as String)
            .toList();
      });
    } catch (e) {
      print("Error fetching posts: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock),
              SizedBox(width: 3),
              Text(FirebaseAuth.instance.currentUser?.displayName ?? "User"),
              Icon(Icons.chevron_right),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: IconButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => ProfileEdit()));
                },
                icon: Icon(Icons.menu),
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset("assets/d.png"),
                  Column(
                    children: [Text("${userImages.length}"), Text("Posts")],
                  ),
                  Column(children: [Text("0"), Text("Followers")]),
                  Column(children: [Text("0"), Text("Following")]),
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Jacop West\nDigital goodies designer @pixsellz\nEverything is designed.",
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                alignment: Alignment.center,
                height: 28,
                width: double.infinity,
                child: Text("Edit Profile"),
              ),
            ),
            SizedBox(height: 20),
            // Horizontal Categories
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: nnn.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Image.asset(nnn[index]["img"] ?? ""),
                        Text(nnn[index]["text"] ?? ""),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            // Tabs
            Expanded(
              child: DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    TabBar(
                      isScrollable: false,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.grey,
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(width: .7, color: Colors.grey),
                      ),
                      tabs: [
                        Tab(icon: Icon(Icons.grid_on)),
                        Tab(icon: Icon(Icons.person_outlined)),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          GridView.builder(
                            padding: EdgeInsets.all(4),
                            itemCount: userImages.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  mainAxisSpacing: 4,
                                  crossAxisSpacing: 4,
                                ),
                            itemBuilder: (context, index) {
                              return Image.network(
                                userImages[index],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(color: Colors.grey);
                                },
                              );
                            },
                          ),
                          // Tab ثانية فارغة
                          Center(child: Text(" ")),
                        ],
                      ),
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
