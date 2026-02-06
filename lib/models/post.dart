
class Post {
  final String id;
  final String user;
  final String avatar;
  final String content;
  final String? image;
  final int likes;
  final int comments;
  final String time;

  Post({
    required this.id,
    required this.user,
    required this.avatar,
    required this.content,
    this.image,
    required this.likes,
    required this.comments,
    required this.time,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      user: json['user'],
      avatar: json['avatar'],
      content: json['content'],
      image: json['image'],
      likes: json['likes'],
      comments: json['comments'],
      time: json['time'],
    );
  }
}
