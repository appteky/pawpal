
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/service_model.dart';
import 'package:get/get.dart';

class ServiceMapWidget extends StatelessWidget {
  final List<ServiceModel> services;
  final bool isDark;

  const ServiceMapWidget({
    super.key,
    required this.services,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // Default to SF
    final center = LatLng(37.7749, -122.4194);

    return FlutterMap(
      options: MapOptions(
        initialCenter: center,
        initialZoom: 13.0,
      ),
      children: [
        TileLayer(
          urlTemplate: isDark 
              ? 'https://cartodb-basemaps-{s}.global.ssl.fastly.net/dark_all/{z}/{x}/{y}.png'
              : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.pawpal.app',
        ),
        MarkerLayer(
          markers: services.where((s) => s.coords != null).map((service) {
            return Marker(
              point: LatLng(service.coords!['lat']!, service.coords!['lng']!),
              width: 50,
              height: 50,
              child: GestureDetector(
                onTap: () {
                   // Show bottom sheet or something
                   Get.snackbar('Service', service.name, backgroundColor: Colors.white, colorText: Colors.black);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 4)
                    ]
                  ),
                  child: const Icon(Icons.pets, color: Colors.white, size: 24),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
