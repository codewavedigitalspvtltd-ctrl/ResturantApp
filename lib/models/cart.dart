class CartItemModel {
  String id; // cart item id
  String foodId;
  String restaurantId;
  String name;
  String restaurantName;
  String imageUrl;
  String time;
  String description;
  double price;
  int quantity;
  String? note;

  // For deals or food add-ons
  List<Map<String, dynamic>> selectedAddons;
  bool isDeal;

  CartItemModel({
    required this.id,
    required this.foodId,
    required this.restaurantId,
    required this.name,
    required this.restaurantName,
    required this.imageUrl,
    required this.time,
    required this.description,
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
        "restaurantId": restaurantId,
        "name": name,
        "restaurantName": restaurantName,
        "imageUrl": imageUrl,
        "time": time,
        "description": description,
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
      restaurantId: map["restaurantId"] ?? "",
      name: map["name"],
      restaurantName: map["restaurantName"],
      imageUrl: map["imageUrl"],
      time: map["time"] ?? "",
      description: map["description"] ?? "",
      price: (map["price"] as num).toDouble(),
      quantity: map["quantity"] ?? 1,
      selectedAddons: (map["selectedAddons"] as List?)
              ?.map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          [],
      isDeal: map["isDeal"] ?? false,
      note: map["note"],
    );
  }
}
