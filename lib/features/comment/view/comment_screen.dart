import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/comment/model/comment_model.dart';
import 'package:flutter_application_1/features/comment/viewmodel/comment_cubit.dart'
    show CommentCubit;
import 'package:flutter_application_1/features/comment/viewmodel/comment_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentScreen extends StatelessWidget {
  final String postId;
  final TextEditingController controller = TextEditingController();

  CommentScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('Add Comment')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              BlocBuilder<CommentCubit, CommentState>(
                builder: (context, state) {
                  if (state is CommentLoading) {
                    return const LinearProgressIndicator();
                  } else if (state is CommentError) {
                    return Text(
                      state.message,
                      style: const TextStyle(color: Colors.red),
                    );
                  }
                  return const SizedBox();
                },
              ),

              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: 'Write a comment...',
                ),
              ),

              SizedBox(height: 20),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    final comment = CommentModel(
                      commentId: DateTime.now().millisecondsSinceEpoch
                          .toString(),
                      commentText: controller.text.trim(),
                      userName: 'Ahmed',
                      userId: 'uid123',
                      date: DateTime.now().toString(),
                    );

                    BlocProvider.of<CommentCubit>(
                      context,
                    ).addComment(postId, comment).then((_) {
                      controller.clear();
                      Navigator.pop(context);
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
