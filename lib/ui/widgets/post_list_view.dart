import 'package:flutter/material.dart';
import 'package:local_crud/ui/viewmodels/post_list_view_model.dart';
import 'package:local_crud/ui/widgets/post_delete_dialog.dart';
import 'package:local_crud/ui/widgets/post_form_dialog.dart';

class PostListView extends StatefulWidget {
  const PostListView({super.key});

  @override
  State<PostListView> createState() => _PostListViewState();
}

class _PostListViewState extends State<PostListView> {
  late final PostListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = PostListViewModel();
  }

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
        if (_viewModel.posts.isEmpty) {
          return const Center(
            child: Text('No posts available. Tap + to add a new post.'),
          );
        }
        return ListView.builder(
          itemCount: _viewModel.posts.length,
          itemBuilder: (context, index) {
            final post = _viewModel.posts[index];
            return ListTile(
              title: Text(post.title),
              subtitle: Text(post.content),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case 'edit':
                      showDialog(
                        context: context,
                        builder: (context) {
                          return PostFormDialog.edit(postId: post.id);
                        },
                      );
                      break;
                    case 'delete':
                      showDialog(
                        context: context,
                        builder: (context) {
                          return PostDeleteDialog(postId: post.id);
                        },
                      );
                      break;
                  }
                },
                itemBuilder:
                    (context) => [
                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
              ),
            );
          },
        );
      },
    );
  }
}
