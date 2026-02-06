import 'package:get/get.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class StoreController extends GetxController {
  final products = <Product>[].obs;
  final cartCount = 2.obs; // Mock cart count

  final cartItems = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    products.assignAll(MockData.products);
  }

  void addToCart(Product product) {
    cartItems.add(product);
    cartCount.value = cartItems.length;
    Get.snackbar(
      'Added',
      '${product.name} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
    cartCount.value = cartItems.length;
  }

  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);

  void clearCart() {
    cartItems.clear();
    cartCount.value = 0;
  }
}
