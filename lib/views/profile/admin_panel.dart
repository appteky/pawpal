
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../viewmodels/user_controller.dart';
import '../../viewmodels/service_controller.dart';
import '../../viewmodels/pet_controller.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();
    final serviceController = Get.find<ServiceController>();
    final petController = Get.find<PetController>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Row(
                 children: [
                   IconButton(
                     onPressed: () => userController.setAdminMode(false),
                     icon: const Icon(LucideIcons.arrowLeft),
                   ),
                   const SizedBox(width: 8),
                   const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                 ],
               ),
               const SizedBox(height: 32),
               
               _buildStatCard(context, 'Total Users', userController.users.length.toString(), Colors.blue),
               const SizedBox(height: 16),
               _buildStatCard(context, 'Active Services', serviceController.services.length.toString(), Colors.purple),
               const SizedBox(height: 16),
               _buildStatCard(context, 'Registered Pets', petController.pets.length.toString(), Colors.green),

               const SizedBox(height: 32),
               const Text('Recent Users', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
               const SizedBox(height: 16),
               
               Obx(() => ListView.builder(
                 shrinkWrap: true,
                 physics: const NeverScrollableScrollPhysics(),
                 itemCount: userController.users.length,
                 itemBuilder: (context, index) {
                   final user = userController.users[index];
                   return ListTile(
                     leading: CircleAvatar(backgroundImage: NetworkImage(user.avatar)),
                     title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                     subtitle: Text(user.email),
                     trailing: Container(
                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                       decoration: BoxDecoration(
                         color: user.role == 'admin' ? Colors.red.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                         borderRadius: BorderRadius.circular(8),
                       ),
                       child: Text(user.role.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: user.role == 'admin' ? Colors.red : Colors.grey)),
                     ),
                   );
                 },
               ))
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
               const SizedBox(height: 4),
               Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
             ],
           ),
           Container(
             padding: const EdgeInsets.all(12),
             decoration: BoxDecoration(
               color: color.withValues(alpha: 0.1),
               shape: BoxShape.circle,
             ),
             child: Icon(LucideIcons.barChart2, color: color),
           )
        ],
      ),
    );
  }
}
