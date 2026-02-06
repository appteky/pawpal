import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/pet.dart';
import '../../models/enums.dart';
import '../../viewmodels/pet_controller.dart';
import '../../services/auth_service.dart';
import 'dart:math';

class AddPetView extends StatefulWidget {
  final Pet? pet;
  const AddPetView({super.key, this.pet});

  @override
  State<AddPetView> createState() => _AddPetViewState();
}

class _AddPetViewState extends State<AddPetView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();

  PetType _selectedType = PetType.dog;
  String _selectedGender = 'Male';

  @override
  void initState() {
    super.initState();
    if (widget.pet != null) {
      _nameController.text = widget.pet!.name;
      _breedController.text = widget.pet!.breed;
      _ageController.text = widget.pet!.age.toString();
      _weightController.text = widget.pet!.weight.toString();
      _selectedType = widget.pet!.type;
      _selectedGender = widget.pet!.gender;
    }
  }

  @override
  Widget build(BuildContext context) {
    final petController = Get.find<PetController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.pet == null ? 'Add New Pet' : 'Edit Pet',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.camera,
                        size: 40,
                        color: Colors.grey,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          LucideIcons.plus,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Pet Details',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('Name', LucideIcons.user),
                validator: (v) => v?.isEmpty == true ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<PetType>(
                initialValue: _selectedType,
                decoration: _inputDecoration('Type', LucideIcons.hand),
                items: PetType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedType = v!),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _breedController,
                decoration: _inputDecoration('Breed', LucideIcons.dna),
                validator: (v) => v?.isEmpty == true ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(
                        'Age (yrs)',
                        LucideIcons.calendar,
                      ),
                      validator: (v) => v?.isEmpty == true ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(
                        'Weight (kg)',
                        LucideIcons.airplay,
                      ),
                      validator: (v) => v?.isEmpty == true ? 'Required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: _selectedGender,
                decoration: _inputDecoration('Gender', LucideIcons.info),
                items: ['Male', 'Female']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedGender = v!),
              ),

              const SizedBox(height: 48),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (widget.pet != null) {
                        // Edit Mode
                        final updatedPet = Pet(
                          id: widget.pet!.id, // Keep same ID
                          ownerId: widget.pet!.ownerId,
                          name: _nameController.text,
                          type: _selectedType,
                          breed: _breedController.text,
                          age: int.tryParse(_ageController.text) ?? 0,
                          gender: _selectedGender,
                          weight: double.tryParse(_weightController.text) ?? 0,
                          photo: widget.pet!.photo,
                          temperament: widget.pet!.temperament,
                          dietaryRestrictions: widget.pet!.dietaryRestrictions,
                          specialNeeds: widget.pet!.specialNeeds,
                          medicalHistory: widget.pet!.medicalHistory,
                          status: widget.pet!.status,
                          healthScore: widget.pet!.healthScore,
                        );
                        petController.updatePet(updatedPet);
                        // Also update viewing pet if we are in detail view context
                        if (petController.viewingPet?.id == widget.pet!.id) {
                          petController.setViewingPetId(
                            updatedPet.id,
                          ); // Trigger refresh
                        }
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Pet profile updated!',
                          backgroundColor: Colors.blue,
                          colorText: Colors.white,
                        );
                      } else {
                        // Add Mode
                        final newPet = Pet(
                          id: Random().nextInt(10000).toString(),
                          ownerId:
                              Get.find<AuthService>().currentUser.value?.id ??
                              'u1',
                          name: _nameController.text,
                          type: _selectedType,
                          breed: _breedController.text,
                          age: int.tryParse(_ageController.text) ?? 0,
                          gender: _selectedGender,
                          weight: double.tryParse(_weightController.text) ?? 0,
                          photo:
                              'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=400', // Mock image
                          temperament: 'Unknown',
                          dietaryRestrictions: 'None',
                          specialNeeds: 'None',
                          medicalHistory: [],
                          status: 'Healthy',
                        );

                        petController.addPet(newPet);
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Pet added successfully!',
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Save Profile',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Theme.of(context).dividerColor),
      ),
    );
  }
}
