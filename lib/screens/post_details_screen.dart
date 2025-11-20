import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fire/models/post_model.dart';
import 'package:fire/cubits/comments_cubit/comments_cubit.dart';
import 'package:fire/cubits/comments_cubit/comments_state.dart';
import 'package:fire/services/comments_service.dart';
import 'package:fire/services/auth_service.dart';

class PostDetailsScreen extends StatelessWidget {
  final PostModel post;

  PostDetailsScreen({super.key, required this.post});

  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CommentsCubit(
        commentsService: CommentsService(),
        authService: AuthService(),
      )..listenToComments(post.id),
      child: Scaffold(
        appBar: AppBar(title: Text(post.title)),

        body: Column(
          children: [
            // Post content
            ListTile(
              title: Text(post.title),
              subtitle: Text(post.content),
            ),

            const Divider(),

            // Comments
            Expanded(
              child: BlocBuilder<CommentsCubit, CommentsState>(
                builder: (context, state) {
                  if (state is CommentsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is CommentsError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is CommentsLoaded) {
                    return ListView.builder(
                      itemCount: state.comments.length,
                      itemBuilder: (_, index) {
                        final c = state.comments[index];
                        return ListTile(
                          title: Text(c.commentText),
                          subtitle: Text("User: ${c.userId}"),
                        );
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),

            // Add comment
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: commentController,
                      decoration: const InputDecoration(
                        hintText: "Write a comment...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (commentController.text.trim().isEmpty) return;

                      context.read<CommentsCubit>().addComment(
                        post.id,
                        commentController.text.trim(),
                      );

                      commentController.clear();
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
