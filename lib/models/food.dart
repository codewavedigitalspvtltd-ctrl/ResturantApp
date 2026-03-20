import 'package:cloud_firestore/cloud_firestore.dart';

class FoodItemModel {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final String time;
  final String description;
  final String restaurantId;
  final String restaurantName;
  final String restaurantPicture;
  final List<Map<String, dynamic>> choices; // name, price, image

  FoodItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.time,
    required this.description,
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantPicture,
    required this.choices,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'imageUrl': imageUrl,
      'price': price,
      'time': time,
      'description': description,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'restaurantPicture': restaurantPicture,
      'choices': choices,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory FoodItemModel.fromMap(Map<String, dynamic> map) {
    return FoodItemModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      time: map['time'] ?? '',
      description: map['description'] ?? '',
      restaurantId: map['restaurantId'] ?? '',
      restaurantName: map['restaurantName'] ?? '',
      restaurantPicture: map['restaurantPicture'] ?? '',
      choices: List<Map<String, dynamic>>.from(map['choices'] ?? []),
    );
  }
}
