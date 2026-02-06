import '../models/enums.dart';
import '../models/pet.dart';
import '../models/medical_record.dart';
import '../models/service_model.dart';
import '../models/product.dart';
import '../models/post.dart';
import '../models/lost_pet.dart';
import '../models/user_profile.dart';
import '../models/vendor.dart';

class MockData {
  static final List<UserProfile> users = [
    UserProfile(
      id: 'u1',
      name: 'Roshan Justin',
      email: 'roshan@pawpal.com',
      role: 'admin',
      joinedDate: '2023-01-15',
      avatar: 'https://i.pravatar.cc/150?u=roshan',
      location: 'Austin, TX',
    ),
    UserProfile(
      id: 'u2',
      name: 'Sarah Miller',
      email: 'sarah.m@gmail.com',
      role: 'user',
      joinedDate: '2023-06-20',
      avatar: 'https://i.pravatar.cc/150?u=sarah',
      location: 'Denver, CO',
    ),
    UserProfile(
      id: 'u3',
      name: 'Dr. James Wilson',
      email: 'james@happytails.com',
      role: 'vendor',
      joinedDate: '2023-03-10',
      avatar: 'https://i.pravatar.cc/150?u=james',
      location: 'Austin, TX',
    ),
  ];

  static final List<Vendor> vendors = [
    Vendor(
      id: 'v1',
      name: 'Elite Pet Wellness Group',
      avatar: 'https://i.pravatar.cc/150?u=elitepet',
      coverImage:
          'https://images.unsplash.com/photo-1516734212186-a967f81ad0d7?auto=format&fit=crop&q=80&w=800',
      description:
          'Specializing in holistic pet care and luxury grooming services. We treat every pet like our own family member.',
      rating: 4.8,
      reviews: 245,
      address: '123 Pet Lane, Central Valley, TX',
      phone: '+1 (555) 123-4567',
      email: 'hello@elitepetwellness.com',
      joinedDate: '2022-05-12',
      verified: true,
      services: ['s1', 's3'],
    ),
    Vendor(
      id: 'v2',
      name: 'City Vet Specialists',
      avatar: 'https://i.pravatar.cc/150?u=cityvet',
      coverImage:
          'https://images.unsplash.com/photo-1628009368231-7bb7cfcb0def?auto=format&fit=crop&q=80&w=800',
      description:
          'State-of-the-art veterinary clinic with 24/7 emergency care. Our team of specialists is dedicated to your pet\'s health.',
      rating: 4.9,
      reviews: 512,
      address: '45 Vet Blvd, East Side, TX',
      phone: '+1 (555) 987-6543',
      email: 'care@cityvet.com',
      joinedDate: '2021-11-20',
      verified: true,
      services: ['s2'],
    ),
  ];

  static final List<Pet> pets = [
    Pet(
      id: '1',
      ownerId: 'u1',
      name: 'Luna',
      type: PetType.dog,
      breed: 'Golden Retriever',
      age: 3,
      gender: 'Female',
      weight: 28,
      photo:
          'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=200&h=200',
      temperament: 'Friendly, active, and loves swimming. Good with children.',
      dietaryRestrictions: 'Grain-free diet only. Sensitive to chicken.',
      specialNeeds: 'Needs daily long walks and mental stimulation toys.',
      medicalHistory: [
        MedicalRecord(
          id: 'm1',
          date: '2023-12-15',
          type: 'Vaccination',
          title: 'Rabies Booster',
          provider: 'Happy Tails Vet',
          cost: '\$45.00',
          nextVisit: '2024-12-15',
          isVaccinationCert: true,
          attachments: [
            {'name': 'rabies_cert_2023.pdf', 'type': 'pdf', 'url': '#'},
          ],
        ),
        MedicalRecord(
          id: 'm2',
          date: '2024-02-10',
          type: 'Checkup',
          title: 'Annual Wellness Exam',
          notes:
              'All clear, weight is stable. Recommended heartworm prevention.',
          provider: 'Happy Tails Vet',
          cost: '\$120.00',
        ),
        MedicalRecord(
          id: 'm3',
          date: '2024-03-05',
          type: 'Other',
          title: 'Dental Cleaning',
          provider: 'PetSmiles Clinic',
          cost: '\$250.00',
          notes: 'Full cleaning and scaling. Minor gum irritation noted.',
        ),
      ],
    ),
    Pet(
      id: '2',
      ownerId: 'u2',
      name: 'Milo',
      type: PetType.cat,
      breed: 'Maine Coon',
      age: 2,
      gender: 'Male',
      weight: 6,
      photo:
          'https://images.unsplash.com/photo-1533738363-b7f9aef128ce?auto=format&fit=crop&q=80&w=200&h=200',
      temperament: 'Calm, observant, and very vocal. Enjoys high perches.',
      dietaryRestrictions: 'Wet food preference. No specific allergies.',
      specialNeeds: 'Frequent brushing required for long fur.',
      medicalHistory: [
        MedicalRecord(
          id: 'm4',
          date: '2024-01-20',
          type: 'Vaccination',
          title: 'FVRCP',
          provider: 'City Cat Hospital',
          cost: '\$65.00',
          nextVisit: '2025-01-20',
          isVaccinationCert: true,
          attachments: [
            {'name': 'fvrcp_milo_2024.pdf', 'type': 'pdf', 'url': '#'},
          ],
        ),
        MedicalRecord(
          id: 'm5',
          date: '2023-11-05',
          type: 'Surgery',
          title: 'Neutering',
          notes: 'Recovered perfectly. Incision site healed in 10 days.',
          provider: 'City Cat Hospital',
          cost: '\$150.00',
        ),
      ],
    ),
  ];

  static final List<ServiceModel> services = [
    ServiceModel(
      id: 's1',
      vendorId: 'v1',
      name: 'Paws & Bubbles Spa',
      category: 'Spa',
      rating: 4.8,
      reviews: 124,
      price: '\$45+',
      distance: '1.2 km',
      image:
          'https://images.unsplash.com/photo-1516734212186-a967f81ad0d7?auto=format&fit=crop&q=80&w=400',
      address: '123 Pet Lane, Central Valley',
      description:
          'A full spa experience for your furry friends. Includes organic shampoo, gentle blow-dry, and a calming massage.',
      coords: {'lat': 37.7749, 'lng': -122.4194},
    ),
    ServiceModel(
      id: 's2',
      vendorId: 'v2',
      name: 'Happy Tails Veterinary',
      category: 'Veterinary',
      rating: 4.9,
      reviews: 350,
      price: '\$60+',
      distance: '0.8 km',
      image:
          'https://images.unsplash.com/photo-1628009368231-7bb7cfcb0def?auto=format&fit=crop&q=80&w=400',
      address: '45 Vet Blvd, East Side',
      description:
          'Professional veterinary consultations, vaccinations, and emergency services. Your pet\'s health is our top priority.',
      coords: {'lat': 37.7849, 'lng': -122.4094},
    ),
    ServiceModel(
      id: 's3',
      vendorId: 'v1',
      name: 'Elite Grooming Studio',
      category: 'Grooming',
      rating: 4.7,
      reviews: 89,
      price: '\$35+',
      distance: '2.5 km',
      image:
          'https://images.unsplash.com/photo-1591946614421-1fbf5218fcae?auto=format&fit=crop&q=80&w=400',
      address: '78 Groomer Way, West Hills',
      description:
          'Expert breed-specific cuts and standard maintenance grooming. We use only premium products for a shiny coat.',
      coords: {'lat': 37.7649, 'lng': -122.4294},
    ),
  ];

  static final List<Product> products = [
    Product(
      id: 'p1',
      name: 'Premium Puppy Kibble',
      price: 49.99,
      category: 'Food',
      image:
          'https://images.unsplash.com/photo-1589924691995-400dc9ecc119?auto=format&fit=crop&q=80&w=400',
      description: 'High-protein grain-free formula for growing pups.',
    ),
    Product(
      id: 'p2',
      name: 'Squeaky Rubber Bone',
      price: 12.50,
      category: 'Toys',
      image:
          'https://images.unsplash.com/photo-1576201836106-db1758fd1c97?auto=format&fit=crop&q=80&w=400',
      description: 'Durable and non-toxic toy for heavy chewers.',
    ),
  ];

  static final List<Post> posts = [
    Post(
      id: 'post1',
      user: 'Sarah Miller',
      avatar: 'https://i.pravatar.cc/150?u=sarah',
      content:
          'Finally taught Luna how to high-five! Such a smart girl 🐶✨ #DogTraining #ProudPetParent',
      image:
          'https://images.unsplash.com/photo-1587300003388-59208cc962cb?auto=format&fit=crop&q=80&w=600',
      likes: 42,
      comments: 5,
      time: '2h ago',
    ),
  ];

  static final List<LostPet> lostPets = [
    LostPet(
      id: 'l1',
      name: 'Charlie',
      lastSeen: 'Oak Park, Downtown',
      description:
          'Beagle with a blue collar. Very friendly but easily spooked.',
      image:
          'https://images.unsplash.com/photo-1537151608828-ea2b11777ee8?auto=format&fit=crop&q=80&w=200',
      contact: '+1 234 567 890',
      status: 'Lost',
    ),
  ];
}
