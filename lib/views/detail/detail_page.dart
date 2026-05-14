import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/detail_controller.dart';
import '../../models/product_model.dart';
import '../../models/cart_item_model.dart';

const _cream = Color(0xFFF8F4F0);
const _red = Color(0xFFD32F2F);
const _redLight = Color(0xFFFFEBEE);
const _textDark = Color(0xFF2C2C2C);
const _textMuted = Color(0xFF9E9E9E);

class DetailPage extends StatelessWidget {
  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final DetailController detailController = Get.put(DetailController());
    final CartController cartController = Get.find<CartController>();
    final AuthController authController = Get.find<AuthController>();

    detailController.setProduct(product);

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _red,
        foregroundColor: Colors.white,
        title: const Text(
          'Detail Produk',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280,
              width: double.infinity,
              color: Colors.white,
              child: PageView.builder(
                itemCount:
                    product.images.isNotEmpty ? product.images.length : 1,
                itemBuilder: (context, index) {
                  final imageUrl = product.images.isNotEmpty
                      ? product.images[index]
                      : product.thumbnail;
                  return Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFEEE8E4),
                      child: const Icon(Icons.image_not_supported,
                          size: 60, color: _textMuted),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: _red,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _redLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '-${product.discountPercentage.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: _red,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      _InfoChip(
                          label: product.brand, icon: Icons.business_outlined),
                      _InfoChip(
                          label: product.category,
                          icon: Icons.category_outlined),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: _textDark,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.inventory_2_outlined,
                          color: _textMuted, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        'Stok: ${product.stock}',
                        style: const TextStyle(color: _textMuted, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: Color(0xFFEEE8E4)),
                  const SizedBox(height: 14),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: _textMuted,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Jumlah',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(() => Row(
                        children: [
                          _QtyButton(
                            icon: Icons.remove_rounded,
                            onTap: detailController.decrement,
                            enabled: detailController.quantity.value > 1,
                          ),
                          const SizedBox(width: 18),
                          Text(
                            '${detailController.quantity.value}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: _textDark,
                            ),
                          ),
                          const SizedBox(width: 18),
                          _QtyButton(
                            icon: Icons.add_rounded,
                            onTap: detailController.increment,
                            enabled:
                                detailController.quantity.value < product.stock,
                          ),
                          const Spacer(),
                          Text(
                            'Maks: ${product.stock}',
                            style: const TextStyle(
                                color: _textMuted, fontSize: 12),
                          ),
                        ],
                      )),
                  const SizedBox(height: 24),
                  Obx(() => SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final cartItem = CartItem(
                              productId: product.id,
                              productTitle: product.title,
                              productPrice: product.price,
                              productThumbnail: product.thumbnail,
                              quantity: detailController.quantity.value,
                              username: authController.username.value,
                              productStock: product.stock,
                            );
                            cartController.addToCart(cartItem);
                          },
                          icon: const Icon(Icons.shopping_cart_outlined,
                              size: 20),
                          label: Text(
                            'Add to Cart (\$${(product.price * detailController.quantity.value).toStringAsFixed(2)})',
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w600),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _red,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      )),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _InfoChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _redLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: _red),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: _red,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: enabled ? _red : const Color(0xFFEEE8E4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: enabled ? Colors.white : _textMuted,
          size: 20,
        ),
      ),
    );
  }
}
