import 'package:fire/models/comment_model.dart';

abstract class CommentsState {}

class CommentsInitial extends CommentsState {}

class CommentsLoading extends CommentsState {}

class CommentsLoaded extends CommentsState {
  final List<CommentModel> comments;
  CommentsLoaded(this.comments);
}

class CommentsError extends CommentsState {
  final String message;
  CommentsError(this.message);
}

class CommentAdding extends CommentsState {}

class CommentAdded extends CommentsState {}

class CommentAddError extends CommentsState {
  final String message;
  CommentAddError(this.message);
}
