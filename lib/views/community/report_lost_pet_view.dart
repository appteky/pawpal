import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../viewmodels/community_controller.dart';
import '../../models/lost_pet.dart';
import 'dart:math';

class ReportLostPetView extends StatefulWidget {
  const ReportLostPetView({super.key});

  @override
  State<ReportLostPetView> createState() => _ReportLostPetViewState();
}

class _ReportLostPetViewState extends State<ReportLostPetView> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();

  String _selectedStatus = 'Lost';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Report Pet',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildTypeSelector('Lost', Colors.red)),
                const SizedBox(width: 16),
                Expanded(child: _buildTypeSelector('Found', Colors.green)),
              ],
            ),
            const SizedBox(height: 24),

            Center(
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      LucideIcons.camera,
                      size: 48,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Add Photo',
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Pet Name (if known)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Last Seen Location',
                border: OutlineInputBorder(),
                prefixIcon: Icon(LucideIcons.mapPin),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _contactController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Contact Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(LucideIcons.phone),
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _submitReport,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedStatus == 'Lost'
                      ? Colors.red
                      : Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'SUBMIT REPORT',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSelector(String type, Color color) {
    final isSelected = _selectedStatus == type;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.1)
              : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Theme.of(context).dividerColor,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            type.toUpperCase(),
            style: TextStyle(
              color: isSelected ? color : Colors.grey,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  void _submitReport() {
    if (_descriptionController.text.isNotEmpty &&
        _locationController.text.isNotEmpty) {
      final newReport = LostPet(
        id: Random().nextInt(10000).toString(),
        name: _nameController.text.isEmpty ? 'Unknown' : _nameController.text,
        lastSeen: _locationController.text,
        description: _descriptionController.text,
        image:
            'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&q=80&w=400', // Mock
        contact: _contactController.text,
        status: _selectedStatus,
      );

      Get.find<CommunityController>().lostPets.insert(0, newReport);
      Get.back();
      Get.snackbar(
        'Submitted',
        'Report has been listed on the board.',
        backgroundColor: _selectedStatus == 'Lost' ? Colors.red : Colors.green,
        colorText: Colors.white,
      );
    }
  }
}
