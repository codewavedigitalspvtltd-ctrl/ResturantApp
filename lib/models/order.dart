import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  String orderId;
  String userId;
  String userName;
  String userEmail;
  String paymentId;
  String orderStatus;
  String paymentMethod;
  String restaurantId;
  String restaurantName;
  double subtotal;
  double discount;
  double total;
  String address;
  bool isDelivery; // FALSE = pickup
  GeoPoint location;
  DateTime createdAt;

  List<Map<String, dynamic>> items;

  OrderModel({
    required this.orderId,
    required this.orderStatus,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.paymentId,
    required this.paymentMethod,
    required this.restaurantId,
    required this.restaurantName,
    required this.subtotal,
    required this.discount,
    required this.total,
    required this.address,
    required this.isDelivery,
    required this.location,
    required this.createdAt,
    required this.items,
  });

  Map<String, dynamic> toMap() {
    return {
      "orderId": orderId,
      "userId": userId,
      "orderStatus": orderStatus,
      "userName": userName,
      "userEmail": userEmail,
      "paymentId": paymentId,
      "paymentMethod": paymentMethod,
      "restaurantId": restaurantId,
      "restaurantName": restaurantName,
      "subtotal": subtotal,
      "discount": discount,
      "total": total,
      "address": address,
      "isDelivery": isDelivery,
      "location": location,
      "createdAt": createdAt,
      "items": items,
      "fulfillmentType": isDelivery ? "delivery" : "pickup",
      "isReviewed": false,
      "status": orderStatus,
    };
  }
}
