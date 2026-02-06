import 'package:get/get.dart';
import '../models/pet.dart';
import '../models/medical_record.dart';
import '../data/mock_data.dart';

class PetController extends GetxController {
  final pets = <Pet>[].obs;
  final viewingPetId = RxnString();

  @override
  void onInit() {
    super.onInit();
    pets.assignAll(MockData.pets);
  }

  Pet? get viewingPet =>
      pets.firstWhereOrNull((p) => p.id == viewingPetId.value);

  void setViewingPetId(String? id) {
    viewingPetId.value = id;
  }

  void addPet(Pet pet) {
    pets.add(pet);
  }

  void updatePet(Pet updatedPet) {
    final index = pets.indexWhere((p) => p.id == updatedPet.id);
    if (index != -1) {
      pets[index] = updatedPet;
    }
  }

  void addMedicalRecord(String petId, MedicalRecord record) {
    final index = pets.indexWhere((p) => p.id == petId);
    if (index != -1) {
      final pet = pets[index];
      // Create a new list with the new record added to the beginning
      final updatedHistory = [record, ...pet.medicalHistory];

      // Create a new Pet instance with updated history
      // Note: This requires Pet to be copyable or have a copyWith method.
      // Since we didn't add copyWith, we'll construct it roughly or just mutate (bad practice but quick for this conversion)
      // or better: add copyWith to model.
      // For now, let's re-instantiate.
      pets[index] = Pet(
        id: pet.id,
        ownerId: pet.ownerId,
        name: pet.name,
        type: pet.type,
        breed: pet.breed,
        age: pet.age,
        gender: pet.gender,
        weight: pet.weight,
        photo: pet.photo,
        temperament: pet.temperament,
        dietaryRestrictions: pet.dietaryRestrictions,
        specialNeeds: pet.specialNeeds,
        medicalHistory: updatedHistory,
        healthScore: pet.healthScore,
        status: pet.status,
      );
    }
  }
}
