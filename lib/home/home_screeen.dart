import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/stories.dart';
import 'package:flutter_application_1/features/addpost/model/model_post.dart';
import 'package:flutter_application_1/features/addpost/viewmodel/model_cubit.dart';
import 'package:flutter_application_1/features/addpost/viewmodel/model_state.dart';
import 'package:flutter_application_1/features/comment/view/comment_screen.dart';
import 'package:flutter_application_1/features/comment/viewmodel/comment_cubit.dart';
import 'package:flutter_application_1/home/message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreeen extends StatefulWidget {
  @override
  State<HomeScreeen> createState() => _HomeScreeenState();
}

class _HomeScreeenState extends State<HomeScreeen> {
  @override
  void initState() {
    super.initState();
    context.read<ModelCubit>().getPosts();
  }

  @override
  Widget build(BuildContext context) {
    final double wid = MediaQuery.of(context).size.width;
    String uid = FirebaseAuth.instance.currentUser!.uid;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.camera_alt_outlined),
                ),
                SizedBox(width: 2),
                Image.asset(
                  "assets/Instagram Logo.png",
                  width: 135,
                  height: 30,
                  fit: BoxFit.cover,
                ),
                Spacer(),
                Image.asset("assets/Group 3.png"),
                GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (_) => Message()));
                  },
                  child: Image.asset("assets/Group 1.png"),
                ),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 110, child: Stories()),
              SizedBox(height: 10),
              BlocBuilder<ModelCubit, ModelState>(
                builder: (context, state) {
                  if (state is LoadingState)
                    return Center(child: CircularProgressIndicator());
                  else if (state is LoadedState) {
                    return ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.post.length,
                      itemBuilder: (context, index) {
                        ModelPost post = state.post[index];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Post
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/d.png",
                                    width: 40,
                                    height: 40,
                                  ),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(post.userName),
                                          SizedBox(width: 3),
                                          Image.asset("assets/1.png"),
                                        ],
                                      ),
                                      Text("Tokyo,Japan"),
                                    ],
                                  ),
                                  Spacer(),
                                  PopupMenuButton(
                                    icon: Icon(Icons.more_horiz),
                                    onSelected: (value) async {
                                      if (value == "delete") {
                                        await FirebaseFirestore.instance
                                            .collection("posts")
                                            .doc(post.id)
                                            .delete();
                                        await context
                                            .read<ModelCubit>()
                                            .getPosts();
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        value: "delete",
                                        child: Text("Delete Post"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5),

                            //  Image Post
                            Image.network(
                              post.postimage,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Text(
                                    "PLEASE ADD PHOTO",
                                    style: TextStyle(
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                              width: double.infinity,
                              fit: BoxFit.cover,
                              height: 400,
                            ),
                            SizedBox(height: 10),

                            //  Icons Row
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () async {
                                      setState(() {
                                        if (post.likes.contains(uid)) {
                                          post.likes.remove(uid);
                                        } else {
                                          post.likes.add(uid);
                                        }
                                      });
                                      await FirebaseFirestore.instance
                                          .collection("posts")
                                          .doc(post.id)
                                          .update({"likes": post.likes});
                                    },
                                    icon: Icon(
                                      post.likes.contains(uid)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                    ),
                                    color: post.likes.contains(uid)
                                        ? Colors.red
                                        : Colors.white,
                                  ),
                                  SizedBox(width: 1),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => BlocProvider(
                                            create: (_) => CommentCubit(),
                                            child: CommentScreen(
                                              postId: post.id,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Image.asset("assets/S.png"),
                                  ),
                                  SizedBox(width: 10),
                                  Image.asset("assets/M.png"),
                                  SizedBox(width: wid * 0.1),
                                  Image.asset("assets/Pa.png"),
                                  Spacer(),
                                  Image.asset("assets/Sh.png"),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),

                            //  Likes Text
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                              ),
                              child: Row(
                                children: [
                                  Image.asset("assets/Oo.png"),
                                  SizedBox(width: 3),
                                  Text(
                                    "Liked by Ahmed Anas and ${post.likes.length} ",
                                  ),
                                ],
                              ),
                            ),

                            //  Caption
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(post.caption),
                            ),
                            SizedBox(height: 5),

                            //  Comments Stream
                            StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('posts')
                                  .doc(post.id)
                                  .collection('comments')
                                  .orderBy('date', descending: false)
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData) return SizedBox();
                                final comments = snapshot.data!.docs;
                                return Column(
                                  children: comments.map((doc) {
                                    final data =
                                        doc.data() as Map<String, dynamic>;
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 5,
                                      ),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundImage: AssetImage(
                                              "assets/d.png",
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              "${data['userName']}: ${data['commentText']}",
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                            SizedBox(height: 20),
                          ],
                        );
                      },
                    );
                  }
                  return SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
