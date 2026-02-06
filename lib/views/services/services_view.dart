
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../viewmodels/service_controller.dart';
import '../../viewmodels/theme_controller.dart';
import '../../widgets/service_card.dart';
import '../../widgets/service_map_widget.dart';
import 'service_detail_view.dart';

class ServicesView extends GetView<ServiceController> {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Safe area container for search bar
             Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Theme.of(context).dividerColor),
                        ),
                        child: Row(
                          children: [
                            const Icon(LucideIcons.search, size: 20, color: Colors.grey),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Search grooming, vets...',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Obx(() => IconButton.filled(
                      onPressed: controller.toggleMap,
                      icon: Icon(controller.showMap.value ? LucideIcons.layoutGrid : LucideIcons.map),
                      style: IconButton.styleFrom(
                        backgroundColor: controller.showMap.value ? Theme.of(context).cardColor : Colors.orange,
                        foregroundColor: controller.showMap.value ? Theme.of(context).iconTheme.color : Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.all(12),
                      ),
                    )),
                  ],
                ),
             ),

             // Filters
             Obx(() => !controller.showMap.value ? Container(
                height: 40,
                margin: const EdgeInsets.only(bottom: 16),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: ['All', 'Vet', 'Grooming', 'Spa', 'Training', 'Boarding'].map((cat) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(cat),
                        selected: cat == 'All', // Mock state
                        onSelected: (_) {},
                        backgroundColor: Theme.of(context).cardColor,
                        selectedColor: Colors.orange.withValues(alpha: 0.2),
                        labelStyle: TextStyle(
                           color: cat == 'All' ? Colors.orange : Colors.grey,
                           fontWeight: FontWeight.bold,
                           fontSize: 12
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: cat == 'All' ? Colors.orange : Theme.of(context).dividerColor),
                        ),
                        showCheckmark: false,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    );
                  }).toList(),
                ),
             ) : const SizedBox.shrink()),

             Expanded(
               child: Obx(() {
                 if (controller.showMap.value) {
                   return ServiceMapWidget(
                     services: controller.services, 
                     isDark: themeController.isDark
                   );
                 }
                 
                 return ListView.builder(
                   padding: const EdgeInsets.symmetric(horizontal: 24),
                   itemCount: controller.services.length,
                   itemBuilder: (context, index) {
                     return ServiceCard(
                       service: controller.services[index],
                       onTap: () {
                          controller.setViewingServiceId(controller.services[index].id);
                          Get.to(() => const ServiceDetailView());
                       },
                     );
                   },
                 );
               }),
             ),
          ],
        ),
      ),
    );
  }
}
