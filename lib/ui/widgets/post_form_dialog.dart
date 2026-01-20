import 'package:flutter/material.dart';
import 'package:local_crud/ui/viewmodels/post_form_dialog_view_model.dart';

class PostFormDialog extends StatefulWidget {
  final String? postId;

  const PostFormDialog.create({super.key}) : postId = null;
  const PostFormDialog.edit({super.key, required this.postId});

  @override
  State<PostFormDialog> createState() => _PostFormDialogState();
}

class _PostFormDialogState extends State<PostFormDialog> {
  late final PostFormDialogViewModel _viewModel = PostFormDialogViewModel(
    widget.postId,
  );
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (_viewModel.isEditing) {
      _titleController.text = _viewModel.post!.title;
      _contentController.text = _viewModel.post!.content;
    }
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
        if (_viewModel.isEditing && _viewModel.post == null) {
          return AlertDialog(
            title: const Text('Error'),
            content: const Text(
              'The post you are trying to edit does not exist.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          );
        }
        return Dialog.fullscreen(
          child: Scaffold(
            appBar: AppBar(
              title: Text(_viewModel.isEditing ? 'Edit Post' : 'New Post'),
            ),
            body: Column(
              children: [
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: TextFormField(
                            controller: _titleController,
                            decoration: const InputDecoration(
                              labelText: 'Title',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a title';
                              }
                              return null;
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: TextFormField(
                            controller: _contentController,
                            decoration: const InputDecoration(
                              labelText: 'Content',
                            ),
                            maxLines: 5,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter content';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_viewModel.isEditing) {
                            _viewModel.updatePost(
                              title: _titleController.text,
                              content: _contentController.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Post updated successfully'),
                              ),
                            );
                          } else {
                            _viewModel.createPost(
                              title: _titleController.text,
                              content: _contentController.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Post created successfully'),
                              ),
                            );
                          }
                          Navigator.pop(context);
                        }
                      },
                      child: const Text('Save'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
