import 'package:hive_flutter/hive_flutter.dart';
import '../models/cart_item_model.dart';

class HiveService {
  static const String cartBoxName = 'cart_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(CartItemAdapter());
    await Hive.openBox<CartItem>(cartBoxName);
  }

  Box<CartItem> get cartBox => Hive.box<CartItem>(cartBoxName);

  List<CartItem> getCartItems(String username) {
    return cartBox.values.where((item) => item.username == username).toList();
  }

  Future<void> addToCart(CartItem newItem) async {
    final existingIndex = cartBox.values.toList().indexWhere(
          (item) =>
              item.productId == newItem.productId &&
              item.username == newItem.username,
        );

    if (existingIndex != -1) {
      final existingKey = cartBox.keyAt(existingIndex);
      final existing = cartBox.get(existingKey);
      if (existing != null) {
        existing.quantity = newItem.quantity;
        await existing.save();
      }
    } else {
      await cartBox.add(newItem);
    }
  }

  Future<void> removeFromCart(CartItem item) async {
    await item.delete();
  }

  double getTotalPrice(String username) {
    final items = getCartItems(username);
    return items.fold(
        0, (sum, item) => sum + (item.productPrice * item.quantity));
  }
}
