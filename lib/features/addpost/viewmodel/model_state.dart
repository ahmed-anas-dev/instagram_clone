import 'package:flutter_application_1/features/addpost/model/model_post.dart';

class ModelState {}
class InitialState extends ModelState{}
class LoadingState extends ModelState{}
class LoadedState extends ModelState{
  List<ModelPost>post;
  LoadedState({required this.post});
}
class ErrorState extends ModelState{
  String message;
  ErrorState({required this.message});
}