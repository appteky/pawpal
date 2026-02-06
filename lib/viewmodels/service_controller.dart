
import 'package:get/get.dart';
import '../models/service_model.dart';
import '../models/vendor.dart';
import '../data/mock_data.dart';

class ServiceController extends GetxController {
  final services = <ServiceModel>[].obs;
  final vendors = <Vendor>[].obs;
  final nearbyServices = <ServiceModel>[].obs;
  final loadingNearby = true.obs;
  final viewingServiceId = RxnString();
  final viewingVendorId = RxnString();
  final showMap = false.obs;
  
  // Mock user location
  final userLocation = Rxn<Map<String, double>>();

  @override
  void onInit() {
    super.onInit();
    services.assignAll(MockData.services);
    vendors.assignAll(MockData.vendors);
    fetchNearby();
  }

  ServiceModel? get viewingService => services.firstWhereOrNull((s) => s.id == viewingServiceId.value);
  Vendor? get viewingVendor => vendors.firstWhereOrNull((v) => v.id == viewingVendorId.value);

  void toggleMap() {
    showMap.value = !showMap.value;
  }

  void setViewingServiceId(String? id) {
    viewingServiceId.value = id;
    if (id != null) {
      viewingVendorId.value = null;
    }
  }

  void setViewingVendorId(String? id) {
    viewingVendorId.value = id;
  }

  Future<void> fetchNearby() async {
    loadingNearby.value = true;
    await Future.delayed(const Duration(seconds: 1, milliseconds: 500));
    
    // Mock geolocation success
    userLocation.value = {'lat': 37.7749, 'lng': -122.4194}; // SF
    nearbyServices.assignAll([...services]..shuffle()); // Randomize for mock
    loadingNearby.value = false;
  }

  List<ServiceModel> getServicesByVendor(String vendorId) {
    return services.where((s) => s.vendorId == vendorId).toList();
  }
}
