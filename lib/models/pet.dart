import 'enums.dart';
import 'medical_record.dart';

class Pet {
  final String id;
  final String ownerId;
  final String name;
  final PetType type;
  final String breed;
  final int age;
  final String gender; // 'Male' | 'Female'
  final double weight;
  final String photo;
  final String temperament;
  final String dietaryRestrictions;
  final String specialNeeds;
  final List<MedicalRecord> medicalHistory;
  final double? healthScore;
  final String? status; // 'Healthy' | 'Needs Attention' | 'Treatment'

  Pet({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.type,
    required this.breed,
    required this.age,
    required this.gender,
    required this.weight,
    required this.photo,
    required this.temperament,
    required this.dietaryRestrictions,
    required this.specialNeeds,
    required this.medicalHistory,
    this.healthScore,
    this.status,
  });

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'],
      ownerId: json['ownerId'] ?? 'user_1', // Fallback for existing mocks
      name: json['name'],
      type: PetTypeExtension.fromString(json['type']),
      breed: json['breed'],
      age: json['age'],
      gender: json['gender'],
      weight: (json['weight'] as num).toDouble(),
      photo: json['photo'],
      temperament: json['temperament'],
      dietaryRestrictions: json['dietaryRestrictions'],
      specialNeeds: json['specialNeeds'],
      medicalHistory: (json['medicalHistory'] as List)
          .map((e) => MedicalRecord.fromJson(e))
          .toList(),
      healthScore: (json['healthScore'] as num?)?.toDouble(),
      status: json['status'],
    );
  }
}
