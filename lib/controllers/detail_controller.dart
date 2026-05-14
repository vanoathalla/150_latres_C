import 'package:get/get.dart';
import '../models/product_model.dart';

class DetailController extends GetxController {
  final RxInt quantity = 1.obs;
  Rx<Product?> product = Rx<Product?>(null);

  void setProduct(Product p) {
    product.value = p;
    quantity.value = 1;
  }

  void increment() {
    if (product.value != null && quantity.value < product.value!.stock) {
      quantity.value++;
    }
  }

  void decrement() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}
