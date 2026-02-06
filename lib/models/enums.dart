
enum PetType {
  dog,
  cat,
  bird,
  rabbit,
  other,
}

extension PetTypeExtension on PetType {
  String get label {
    switch (this) {
      case PetType.dog:
        return 'Dog';
      case PetType.cat:
        return 'Cat';
      case PetType.bird:
        return 'Bird';
      case PetType.rabbit:
        return 'Rabbit';
      case PetType.other:
        return 'Other';
    }
  }

  static PetType fromString(String type) {
    switch (type) {
      case 'Dog':
        return PetType.dog;
      case 'Cat':
        return PetType.cat;
      case 'Bird':
        return PetType.bird;
      case 'Rabbit':
        return PetType.rabbit;
      default:
        return PetType.other;
    }
  }
}
