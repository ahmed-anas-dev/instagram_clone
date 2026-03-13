class CommentModel {
  String commentId;
  String commentText;
  String userName;
  String userId;
  String date;
  CommentModel({
    required this.commentText,
    required this.commentId,
    required this.date,
    required this.userId,
    required this.userName,
  });
  factory CommentModel.fromJson(Map json) {
    return CommentModel(
      commentText: json["commentText"],
      commentId: json["commentId"],
      date: json["date"],
      userId: json["userId"],
      userName: json["userName"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "commentId": commentId,
      "commentText": commentText,
      "userName": userName,
      "userId": userId,
      "date": date,
    };
  }
}
