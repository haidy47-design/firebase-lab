class CommentModel {
  final String id;
  final String userId;
  final String commentText;

  CommentModel({
    required this.id,
    required this.userId,
    required this.commentText,
  });

  factory CommentModel.fromFirestore(Map<String, dynamic> data, String id) {
    return CommentModel(
      id: id,
      userId: data['userId'] ?? "",
      commentText: data['commentText'] ?? "",
    );
  }
}
