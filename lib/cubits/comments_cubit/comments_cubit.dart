import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fire/cubits/comments_cubit/comments_state.dart';
import 'package:fire/services/comments_service.dart';
import 'package:fire/services/auth_service.dart';

class CommentsCubit extends Cubit<CommentsState> {
  final CommentsService commentsService;
  final AuthService authService;

  CommentsCubit({
    required this.commentsService,
    required this.authService,
  }) : super(CommentsInitial());

  StreamSubscription? _subscription;

  void listenToComments(String postId) {
    emit(CommentsLoading());
    _subscription = commentsService.streamComments(postId).listen(
          (comments) => emit(CommentsLoaded(comments)),
      onError: (e) => emit(CommentsError(e.toString())),
    );
  }

  Future<void> addComment(String postId, String text) async {
    emit(CommentAdding());
    try {
      final userId = authService.currentUserId;

      await commentsService.addComment(
        postId: postId,
        userId: userId!,
        commentText: text,
      );

      emit(CommentAdded());
    } catch (e) {
      emit(CommentAddError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
