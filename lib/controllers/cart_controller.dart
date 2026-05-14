import 'package:get/get.dart';
import '../models/cart_item_model.dart';
import '../services/hive_service.dart';

class CartController extends GetxController {
  final HiveService _hiveService = HiveService();

  final RxList<CartItem> cartItems = <CartItem>[].obs;
  final RxString currentUsername = ''.obs;

  void loadCart(String username) {
    currentUsername.value = username;
    _refreshCart();
  }

  void _refreshCart() {
    cartItems.assignAll(_hiveService.getCartItems(currentUsername.value));
  }

  Future<void> addToCart(CartItem item) async {
    await _hiveService.addToCart(item);
    _refreshCart();
    Get.snackbar(
      'Berhasil',
      '${item.productTitle} ditambahkan ke cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> removeFromCart(CartItem item) async {
    await _hiveService.removeFromCart(item);
    _refreshCart();
    Get.snackbar(
      'Dihapus',
      '${item.productTitle} dihapus dari cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  double get totalPrice => _hiveService.getTotalPrice(currentUsername.value);

  int get itemCount => cartItems.length;
}
