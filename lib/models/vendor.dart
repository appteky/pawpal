
class Vendor {
  final String id;
  final String name;
  final String avatar;
  final String coverImage;
  final String description;
  final double rating;
  final int reviews;
  final String address;
  final String phone;
  final String email;
  final String joinedDate;
  final bool verified;
  final List<String> services;

  Vendor({
    required this.id,
    required this.name,
    required this.avatar,
    required this.coverImage,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.address,
    required this.phone,
    required this.email,
    required this.joinedDate,
    required this.verified,
    required this.services,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
      coverImage: json['coverImage'],
      description: json['description'],
      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'],
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      joinedDate: json['joinedDate'],
      verified: json['verified'],
      services: List<String>.from(json['services']),
    );
  }
}
