import 'package:flutter_application_1/features/comment/model/comment_model.dart';

class CommentState {}
class CommentInitial extends CommentState{}
class CommentLoading extends CommentState{}

class CommentLoaded extends CommentState{
  List <CommentModel>comment;
  CommentLoaded({required this.comment});
}
class CommentError extends CommentState{
  String message;
  CommentError({required this.message});
}
