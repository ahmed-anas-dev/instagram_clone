import 'package:cloud_firestore/cloud_firestore.dart';

class ModelPost {
  String id;
  String userName;
  String postimage;
  String caption;
  Timestamp? date;
  String userId;
  List<String> likes;
  ModelPost({
    required this.caption,
    required this.date,
    required this.postimage,
    required this.userName,
    required this.id,
    required this.userId,
    required this.likes,
  });
  factory ModelPost.fromJson(Map<String,dynamic> json,String id) {
    return ModelPost(
      caption: json["caption"] ?? "",
      date: json["date"]??Timestamp.now(),
      postimage: json["postImage"] ?? "",
      userName: json["username"] ?? "",
      id:id,
      
      userId: json["userId"],
      likes:List<String>.from( json["likes"])
    );
  }
}
