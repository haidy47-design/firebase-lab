import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fire/cubits/feed_cubit/feed_cubit.dart';
import 'package:fire/cubits/feed_cubit/feed_state.dart';
import 'package:fire/screens/post_details_screen.dart';
import 'package:fire/services/posts_service.dart';
import 'package:fire/services/auth_service.dart';

class FeedScreen extends StatelessWidget {
  FeedScreen({super.key});

  final postsService = PostsService();
  final authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      FeedCubit(postsService: postsService)..listenToPosts(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Social Feed"),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await postsService.addPost(
              title: "New Test Post",
              content: "This is a test post added from FAB",
              userId: authService.currentUserId!,
            );
          },
          child: const Icon(Icons.add),
        ),

        body: BlocBuilder<FeedCubit, FeedState>(
          builder: (context, state) {
            if (state is FeedLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is FeedError) {
              return Center(child: Text(state.message));
            }

            if (state is FeedLoaded) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (_, index) {
                  final post = state.posts[index];
                  return ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.content),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PostDetailsScreen(post: post),
                        ),
                      );
                    },
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
