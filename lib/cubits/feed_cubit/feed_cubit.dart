import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fire/cubits/feed_cubit/feed_state.dart';
import 'package:fire/services/posts_service.dart';

class FeedCubit extends Cubit<FeedState> {
  final PostsService postsService;

  FeedCubit({required this.postsService}) : super(FeedInitial());

  StreamSubscription? _subscription;

  void listenToPosts() {
    emit(FeedLoading());

    _subscription = postsService.streamPosts().listen(
          (posts) => emit(FeedLoaded(posts)),
      onError: (e) => emit(FeedError(e.toString())),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
