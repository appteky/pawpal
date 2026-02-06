
class LostPet {
  final String id;
  final String name;
  final String lastSeen;
  final String description;
  final String image;
  final String contact;
  final String status; // 'Lost' | 'Found'

  LostPet({
    required this.id,
    required this.name,
    required this.lastSeen,
    required this.description,
    required this.image,
    required this.contact,
    required this.status,
  });

  factory LostPet.fromJson(Map<String, dynamic> json) {
    return LostPet(
      id: json['id'],
      name: json['name'],
      lastSeen: json['lastSeen'],
      description: json['description'],
      image: json['image'],
      contact: json['contact'],
      status: json['status'],
    );
  }
}
