import 'package:flutter/material.dart';
import 'package:local_crud/ui/viewmodels/post_delete_dialog_view_model.dart';

class PostDeleteDialog extends StatefulWidget {
  final String postId;

  const PostDeleteDialog({super.key, required this.postId});

  @override
  State<PostDeleteDialog> createState() => _PostDeleteDialogState();
}

class _PostDeleteDialogState extends State<PostDeleteDialog> {
  late final PostDeleteDialogViewModel _viewModel = PostDeleteDialogViewModel(
    widget.postId,
  );

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        if (_viewModel.post == null) {
          return AlertDialog(
            title: Text('Error'),
            content: Text('Post not found.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('OK'),
              ),
            ],
          );
        }

        return AlertDialog(
          title: const Text('Delete Post'),
          content: Text(
            'Are you sure you want to delete this post "${_viewModel.post?.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                _viewModel.deletePost();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Post deleted successfully')),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
