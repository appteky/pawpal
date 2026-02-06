import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../viewmodels/community_controller.dart';
import '../../models/post.dart';
import '../../services/auth_service.dart';

class CreatePostView extends StatefulWidget {
  const CreatePostView({super.key});

  @override
  State<CreatePostView> createState() => _CreatePostViewState();
}

class _CreatePostViewState extends State<CreatePostView> {
  final _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create Post',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _submitPost,
            child: const Text(
              'POST',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(
                    Get.find<AuthService>().currentUser.value?.avatar ??
                        'https://i.pravatar.cc/150',
                  ),
                  radius: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Get.find<AuthService>().currentUser.value?.name ??
                            'User',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'Public',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _contentController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'What\'s on your mind?',
                border: InputBorder.none,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildAttachmentAction(
                    LucideIcons.image,
                    'Photo',
                    Colors.green,
                  ),
                  _buildAttachmentAction(
                    LucideIcons.camera,
                    'Camera',
                    Colors.blue,
                  ),
                  _buildAttachmentAction(
                    LucideIcons.smile,
                    'Feeling',
                    Colors.orange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentAction(IconData icon, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  void _submitPost() {
    if (_contentController.text.isNotEmpty) {
      final user = Get.find<AuthService>().currentUser.value;
      final newPost = Post(
        id: DateTime.now().toString(),
        user: user?.name ?? 'User',
        avatar: user?.avatar ?? 'https://i.pravatar.cc/150',
        content: _contentController.text,
        time: 'Just now',
        likes: 0,
        comments: 0,
      );

      Get.find<CommunityController>().posts.insert(0, newPost);
      Get.back();
      Get.snackbar(
        'Success',
        'Post published!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }
}
