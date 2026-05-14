import 'package:hive/hive.dart';

part 'cart_item_model.g.dart';

@HiveType(typeId: 0)
class CartItem extends HiveObject {
  @HiveField(0)
  late int productId;

  @HiveField(1)
  late String productTitle;

  @HiveField(2)
  late double productPrice;

  @HiveField(3)
  late String productThumbnail;

  @HiveField(4)
  late int quantity;

  @HiveField(5)
  late String username;

  @HiveField(6)
  late int productStock;

  CartItem({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productThumbnail,
    required this.quantity,
    required this.username,
    required this.productStock,
  });
}
