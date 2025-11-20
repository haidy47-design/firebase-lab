class PostModel {
  final String id;
  final String title;
  final String content;

  PostModel({
    required this.id,
    required this.title,
    required this.content,
  });

  factory PostModel.fromFirestore(Map<String, dynamic> data, String id) {
    return PostModel(
      id: id,
      title: data['title'] ?? "",
      content: data['content'] ?? "",
    );
  }
}
