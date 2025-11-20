import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/models/comment_model.dart';

class CommentsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference _commentsRef(String postId) {
    return _firestore.collection('posts').doc(postId).collection('comments');
  }

  Stream<QuerySnapshot> streamCommentsQuerySnapshot(String postId) {
    return _commentsRef(postId).orderBy('createdAt', descending: true).snapshots();
  }

  Stream<List<CommentModel>> streamComments(String postId) {
    return streamCommentsQuerySnapshot(postId).map((snap) {
      return snap.docs.map((d) {
        return CommentModel.fromFirestore(d.data() as Map<String, dynamic>, d.id);
      }).toList();
    });
  }

  Future<DocumentReference> addComment({
    required String postId,
    required String userId,
    required String commentText,
  }) {
    return _commentsRef(postId).add({
      'userId': userId,
      'commentText': commentText,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
