import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'add_pet_view.dart';
import '../../models/medical_record.dart';
import '../../viewmodels/pet_controller.dart';

class PetDetailView extends GetView<PetController> {
  const PetDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // When navigating here, we expect viewingPet to be set in controller
    return Obx(() {
      final pet = controller.viewingPet;
      if (pet == null) {
        return const Scaffold(body: Center(child: Text('Pet not found')));
      }

      return Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              leading: IconButton(
                icon: const Icon(LucideIcons.arrowLeft),
                onPressed: () => Get.back(),
                style: IconButton.styleFrom(
                  backgroundColor: Theme.of(
                    context,
                  ).scaffoldBackgroundColor.withValues(alpha: 0.5),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(LucideIcons.edit3),
                  onPressed: () {
                    Get.to(() => AddPetView(pet: pet));
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: Theme.of(
                      context,
                    ).scaffoldBackgroundColor.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(pet.photo, fit: BoxFit.cover),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pet.name,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.w900),
                            ),
                            Text(
                              '${pet.breed} • ${pet.age} yrs',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: pet.gender == 'Male'
                                ? Colors.blue.withValues(alpha: 0.1)
                                : Colors.pink.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            pet.gender == 'Male'
                                ? LucideIcons.moveRight
                                : LucideIcons
                                      .moveUpRight, // Approximation for gender symbols if needed, or stick to simple
                            // Actually Lucide might not have gender symbols, let's use colors mainly or generic icons
                            color: pet.gender == 'Male'
                                ? Colors.blue
                                : Colors.pink,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem(
                          context,
                          'Weight',
                          '${pet.weight} kg',
                          Icons.monitor_weight,
                        ),
                        _buildStatItem(
                          context,
                          'Height',
                          '42 cm',
                          LucideIcons.ruler,
                        ), // Mock height
                        _buildStatItem(
                          context,
                          'Status',
                          pet.status ?? 'Healthy',
                          LucideIcons.activity,
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    _buildInfoSection(context, 'Temperament', pet.temperament),
                    _buildInfoSection(context, 'Diet', pet.dietaryRestrictions),
                    _buildInfoSection(
                      context,
                      'Special Needs',
                      pet.specialNeeds,
                    ),

                    const SizedBox(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Medical History',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        TextButton(
                          onPressed: () {
                            // Open Add Record Dialog
                            _showAddRecordDialog(context, pet.id);
                          },
                          child: const Text('ADD RECORD'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: pet.medicalHistory.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        return _buildMedicalRecordCard(
                          context,
                          pet.medicalHistory[index],
                        );
                      },
                    ),

                    const SizedBox(height: 48),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.orange, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalRecordCard(BuildContext context, MedicalRecord record) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              LucideIcons.fileText,
              color: Colors.blue,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '${record.date} • ${record.type}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          if (record.isVaccinationCert == true)
            const Icon(LucideIcons.checkCircle, color: Colors.green, size: 16),
        ],
      ),
    );
  }

  void _showAddRecordDialog(BuildContext context, String petId) {
    final titleController = TextEditingController();
    final notesController = TextEditingController();

    Get.defaultDialog(
      title: 'Add Medical Record',
      content: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              hintText: 'e.g. Vaccination',
            ),
          ),
          TextField(
            controller: notesController,
            decoration: const InputDecoration(labelText: 'Notes'),
          ),
        ],
      ),
      textConfirm: 'Save',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () {
        if (titleController.text.isNotEmpty) {
          final record = MedicalRecord(
            id: DateTime.now().toString(),
            date: DateTime.now().toString().split(' ')[0],
            type: 'Other',
            title: titleController.text,
            notes: notesController.text,
          );
          controller.addMedicalRecord(petId, record);
          Get.back();
        }
      },
    );
  }
}
