
class ServiceModel {
  final String id;
  final String vendorId;
  final String name;
  final String category; // 'Grooming' | 'Veterinary' | 'Spa' | 'Training' | 'Boarding'
  final double rating;
  final int reviews;
  final String price;
  final String distance;
  final String image;
  final String address;
  final String? description;
  final Map<String, double>? coords;

  ServiceModel({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.distance,
    required this.image,
    required this.address,
    this.description,
    this.coords,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      vendorId: json['vendorId'],
      name: json['name'],
      category: json['category'],
      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'],
      price: json['price'],
      distance: json['distance'],
      image: json['image'],
      address: json['address'],
      description: json['description'],
      coords: json['coords'] != null
          ? {
              'lat': (json['coords']['lat'] as num).toDouble(),
              'lng': (json['coords']['lng'] as num).toDouble(),
            }
          : null,
    );
  }
}
