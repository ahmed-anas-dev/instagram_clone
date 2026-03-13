import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/addpost/viewmodel/model_cubit.dart';
import 'package:flutter_application_1/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddScreen extends StatelessWidget {
  AddScreen({super.key});

  final captionController = TextEditingController();
  final imageUrlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Add Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                hintText: "Enter image URL...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: captionController,
              decoration: InputDecoration(
                hintText: "Write a caption...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                if (imageUrlController.text.isEmpty) return;

                //CollectionReference posts =FirebaseFirestore.instance.collection("posts");

                await FirebaseFirestore.instance.collection("posts").add({
                  "username": "Ahmed Anas",
                  "caption": captionController.text,
                  "postImage": imageUrlController.text,
                  "date": Timestamp.now(),
                  "userId": FirebaseAuth.instance.currentUser!.uid,
                  "likes": [],
                });

                await context.read<ModelCubit>().getPosts();

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },
              child: Text("Upload Post"),
            ),
          ],
        ),
      ),
    );
  }
}
