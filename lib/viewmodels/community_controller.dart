import 'package:get/get.dart';
import '../models/post.dart';
import '../models/lost_pet.dart';
import '../data/mock_data.dart';

class CommunityController extends GetxController {
  final posts = <Post>[].obs;
  final lostPets = <LostPet>[].obs;

  @override
  void onInit() {
    super.onInit();
    posts.assignAll(MockData.posts);
    lostPets.assignAll(MockData.lostPets);
  }

  void deletePost(String id) {
    posts.removeWhere((p) => p.id == id);
  }

  void likePost(String id) {
    // Mock like
    final index = posts.indexWhere((p) => p.id == id);
    if (index != -1) {
      // Create new post with incremented like
      final post = posts[index];
      posts[index] = Post(
        id: post.id,
        user: post.user,
        avatar: post.avatar,
        content: post.content,
        image: post.image,
        likes: post.likes + 1,
        comments: post.comments,
        time: post.time,
      );
    }
  }
}
