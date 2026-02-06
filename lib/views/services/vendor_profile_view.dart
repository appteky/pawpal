
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../viewmodels/service_controller.dart';
import '../../widgets/service_card.dart';
import 'service_detail_view.dart';

class VendorProfileView extends GetView<ServiceController> {
  const VendorProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
       final vendor = controller.viewingVendor;
       if (vendor == null) return const Scaffold(body: Center(child: Text('Vendor not found')));
       
       final vendorServices = controller.getServicesByVendor(vendor.id);

       return Scaffold(
         body: CustomScrollView(
           slivers: [
             SliverAppBar(
               expandedHeight: 200,
               pinned: true,
               leading: IconButton(
                  icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                  onPressed: () => Get.back(),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black26, 
                  ),
               ),
               flexibleSpace: FlexibleSpaceBar(
                 background: Image.network(
                   'https://images.unsplash.com/photo-1599305445671-ac291c95aaa9?auto=format&fit=crop&q=80&w=800', // Mock vendor banner
                   fit: BoxFit.cover,
                   color: Colors.black45,
                   colorBlendMode: BlendMode.darken,
                 ),
                 title: Text(vendor.name, style: const TextStyle(fontWeight: FontWeight.w900)),
               ),
             ),
             SliverToBoxAdapter(
               child: Padding(
                 padding: const EdgeInsets.all(24),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                      Row(
                        children: [
                           const Icon(LucideIcons.mapPin, size: 16, color: Colors.grey),
                           const SizedBox(width: 8),
                           Expanded(child: Text(vendor.address, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                           const Icon(LucideIcons.star, size: 16, color: Colors.orange),
                           const SizedBox(width: 4),
                           Text(vendor.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                           const SizedBox(width: 4),
                           Text('(${vendor.reviews})', style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                      
                      const SizedBox(height: 32),
                      const Text('Services', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 16),
                   ],
                 ),
               ),
             ),
             SliverPadding(
               padding: const EdgeInsets.symmetric(horizontal: 24),
               sliver: SliverList(
                 delegate: SliverChildBuilderDelegate(
                   (context, index) {
                     return Padding(
                       padding: const EdgeInsets.only(bottom: 16),
                       child: ServiceCard(
                         service: vendorServices[index], 
                         onTap: () {
                            controller.setViewingServiceId(vendorServices[index].id);
                            Get.to(() => const ServiceDetailView());
                         }
                       ),
                     );
                   },
                   childCount: vendorServices.length,
                 ),
               ),
             )
           ],
         ),
       );
    });
  }
}
