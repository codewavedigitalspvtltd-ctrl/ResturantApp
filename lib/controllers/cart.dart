import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodapp/models/cart.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  RxList<CartItemModel> cart = <CartItemModel>[].obs;
double get subtotal => cart.fold(0.0, (sum, item) => sum + item.total);

double get discount => 0.0; // add logic later if needed

double get grandTotal => subtotal - discount;
  double get totalPrice => cart.fold(0.0, (sum, item) => sum + item.total);

  Future<void> addToCart(CartItemModel item) async {
    cart.add(item);
    update();
  }

  void removeItem(String id) {
    cart.removeWhere((e) => e.id == id);
    update();
  }

  void updateQuantity(String id, int qty) {
    int index = cart.indexWhere((e) => e.id == id);
    if (index != -1) {
      cart[index].quantity = qty;
      update();
    }
  }

  void updateNote(String id, String note) {
    int index = cart.indexWhere((e) => e.id == id);
    if (index != -1) {
      cart[index].note = note;
      update();
    }
  }

  void clearCart() {
    cart.clear();
    update();
  }
}
