class CartItemModel {
  String id; // cart item id
  String foodId;
  String name;
  String restaurantName;
  String imageUrl;
  double price;
  int quantity;
  String? note;

  // For deals or food add-ons
  List<Map<String, dynamic>> selectedAddons;
  bool isDeal;

  CartItemModel({
    required this.id,
    required this.foodId,
    required this.name,
    required this.restaurantName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.selectedAddons,
    required this.isDeal,
    this.note,
  });

  double get total {
    double addonTotal = 0.0;
    for (var a in selectedAddons) {
      addonTotal += a["price"];
    }
    return (price + addonTotal) * quantity;
  }

  Map<String, dynamic> toMap() => {
        "id": id,
        "foodId": foodId,
        "name": name,
        "restaurantName": restaurantName,
        "imageUrl": imageUrl,
        "price": price,
        "quantity": quantity,
        "selectedAddons": selectedAddons,
        "isDeal": isDeal,
        "note": note,
      };

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      id: map["id"],
      foodId: map["foodId"],
      name: map["name"],
      restaurantName: map["restaurantName"],
      imageUrl: map["imageUrl"],
      price: map["price"],
      quantity: map["quantity"],
      selectedAddons:
          (map["selectedAddons"] as List?)?.map((e) => Map<String, dynamic>.from(e)).toList() ?? [],
      isDeal: map["isDeal"] ?? false,
      note: map["note"],
    );
  }
}