import 'package:foodapp/models/cart.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  RxList<CartItemModel> cart = <CartItemModel>[].obs;
  double get subtotal => cart.fold(0.0, (value, item) => value + item.total);

  double get discount => 0.0; // add logic later if needed

  double get grandTotal => subtotal - discount;
  double get totalPrice => cart.fold(0.0, (value, item) => value + item.total);
  String? get restaurantId =>
      cart.isEmpty
          ? null
          : (cart.first.restaurantId.isEmpty ? null : cart.first.restaurantId);

  Future<bool> addToCart(CartItemModel item) async {
    if (cart.isNotEmpty &&
        restaurantId != null &&
        item.restaurantId != restaurantId) {
      return false;
    }
    cart.add(item);
    cart.refresh();
    update();
    return true;
  }

  void removeItem(String id) {
    cart.removeWhere((e) => e.id == id);
    cart.refresh();
    update();
  }

  void updateQuantity(String id, int qty) {
    int index = cart.indexWhere((e) => e.id == id);
    if (index != -1) {
      cart[index].quantity = qty;
      cart.refresh();
      update();
    }
  }

  void updateNote(String id, String note) {
    int index = cart.indexWhere((e) => e.id == id);
    if (index != -1) {
      cart[index].note = note;
      cart.refresh();
      update();
    }
  }

  void clearCart() {
    cart.clear();
    cart.refresh();
    update();
  }
}
