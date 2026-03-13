import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/features/comment/model/comment_model.dart';
import 'comment_state.dart';

class CommentCubit extends Cubit<CommentState> {
  CommentCubit() : super(CommentInitial());

  Future<void> getComments(String postId) async {
    emit(CommentLoading());

    try {
      QuerySnapshot comment = await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("comments")
          .orderBy("date", descending: true)
          .get();

      List<CommentModel> comments = [];

      for (var doc in comment.docs) {
        comments.add(CommentModel.fromJson(doc.data() as Map<String, dynamic>));
      }

      emit(CommentLoaded(comment: comments));
    } catch (e) {
      emit(CommentError(message: e.toString()));
    }
  }

  Future<void> addComment(String postId, CommentModel comment) async {
    emit(CommentLoading());

    try {
      await FirebaseFirestore.instance
          .collection("posts")
          .doc(postId)
          .collection("comments")
          .doc(comment.commentId)
          .set(comment.toJson());
      List<CommentModel> comm = [];
      comm.add(comment);
      emit(CommentLoaded(comment: comm));

      await getComments(postId);
    } catch (e) {
      emit(CommentError(message: e.toString()));
    }
  }
}
