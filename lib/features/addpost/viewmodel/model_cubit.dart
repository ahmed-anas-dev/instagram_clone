import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/features/addpost/model/model_post.dart';
import 'package:flutter_application_1/features/addpost/viewmodel/model_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ModelCubit extends Cubit<ModelState> {
  ModelCubit() : super(InitialState());

  Future<void> getPosts() async {
    emit(LoadingState());

    try {
      var userNow = FirebaseAuth.instance.currentUser;
      if (userNow == null) throw "User not logged in";

      var posts = await FirebaseFirestore.instance
          .collection("posts")
          .where("userId", isEqualTo: userNow.uid)
          .get();

      List<ModelPost> postList = posts.docs
          .map((doc) => ModelPost.fromJson(doc.data(),doc.id))
          .toList();

      emit(LoadedState(post: postList));
    } catch (e) {
      emit(ErrorState(message: "Error: $e"));
    }
  }
}