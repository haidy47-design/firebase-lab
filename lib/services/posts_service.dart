import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/models/post_model.dart';

class PostsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'posts';

  Stream<QuerySnapshot> streamPostsQuerySnapshot() {
    return _firestore
        .collection(collectionName)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<List<PostModel>> streamPosts() {
    return streamPostsQuerySnapshot().map((snap) {
      return snap.docs.map((d) {
        return PostModel.fromFirestore(d.data() as Map<String, dynamic>, d.id);
      }).toList();
    });
  }

  Future<DocumentReference> addPost({
    required String title,
    required String content,
    required String userId,
  }) {
    return _firestore.collection(collectionName).add({
      'title': title,
      'content': content,
      'userId': userId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<DocumentSnapshot> getPostById(String postId) {
    return _firestore.collection(collectionName).doc(postId).get();
  }
}
