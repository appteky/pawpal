
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String role; // 'admin' | 'user' | 'vendor'
  final String joinedDate;
  final String avatar;
  final String? location;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.joinedDate,
    required this.avatar,
    this.location,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      joinedDate: json['joinedDate'],
      avatar: json['avatar'],
      location: json['location'],
    );
  }
}
