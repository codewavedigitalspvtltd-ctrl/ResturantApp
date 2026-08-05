import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/services/global.dart';
import 'package:get/get.dart';

class RiderDelivery {
  RiderDelivery({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.items,
    required this.amount,
    required this.distanceKm,
    required this.restaurantName,
    this.status = 'available',
  });

  final String id;
  final String customerName;
  final String customerPhone;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> items;
  final double amount;
  final double distanceKm;
  final String restaurantName;
  String status;
}

class RiderDemoController extends GetxController {
  bool isOnline = true;
  String assignedRestaurantId = '';
  String assignedRestaurantName = 'Restaurant Partner';
  String localProfileImagePath = '';

  final List<RiderDelivery> availableDeliveries = [];
  final List<RiderDelivery> completedDeliveries = [];
  RiderDelivery? activeDelivery;

  bool get hasActiveDelivery => activeDelivery != null;
  double get todayEarnings =>
      completedDeliveries.fold(0, (sum, item) => sum + item.amount);
  double get weekEarnings => todayEarnings + 24.50;
  int get completedTrips => completedDeliveries.length;

  void initializeForSignup({
    required String name,
    required String email,
    required String phone,
    required String restaurantId,
    required String restaurantName,
    String localImagePath = '',
  }) {
    currentUser = UserModel()
      ..id = 'rider-demo'
      ..name = name
      ..email = email
      ..phone = phone
      ..userType = 'rider'
      ..address = restaurantName;

    assignedRestaurantId = restaurantId;
    assignedRestaurantName = restaurantName;
    localProfileImagePath = localImagePath;
    isOnline = true;
    _seedDeliveries();
    update();
  }

  void initializeForLogin({
    required String email,
  }) {
    currentUser.id = currentUser.id.isEmpty ? 'rider-demo' : currentUser.id;
    currentUser.name =
        currentUser.name.isEmpty ? 'Demo Rider' : currentUser.name;
    currentUser.email = email;
    currentUser.userType = 'rider';

    if (assignedRestaurantName.isEmpty) {
      assignedRestaurantName = 'Restaurant Partner';
    }

    if (availableDeliveries.isEmpty &&
        completedDeliveries.isEmpty &&
        activeDelivery == null) {
      _seedDeliveries();
    }
    update();
  }

  void toggleOnline(bool value) {
    isOnline = value;
    update();
  }

  void acceptDelivery(RiderDelivery delivery) {
    if (!isOnline || activeDelivery != null) return;
    availableDeliveries.removeWhere((item) => item.id == delivery.id);
    delivery.status = 'picked';
    activeDelivery = delivery;
    update();
  }

  void markPickedUp() {
    if (activeDelivery == null) return;
    activeDelivery!.status = 'on_the_way';
    update();
  }

  void markDelivered() {
    if (activeDelivery == null) return;
    activeDelivery!.status = 'delivered';
    completedDeliveries.insert(0, activeDelivery!);
    activeDelivery = null;
    update();
  }

  void resetDemo() {
    isOnline = true;
    assignedRestaurantId = '';
    assignedRestaurantName = 'Restaurant Partner';
    localProfileImagePath = '';
    availableDeliveries.clear();
    completedDeliveries.clear();
    activeDelivery = null;
    update();
  }

  FileImage? get profileImageProvider {
    if (localProfileImagePath.isEmpty) return null;
    final file = File(localProfileImagePath);
    if (!file.existsSync()) return null;
    return FileImage(file);
  }

  void _seedDeliveries() {
    availableDeliveries
      ..clear()
      ..addAll([
        RiderDelivery(
          id: '#R-104',
          customerName: 'Sarah Khan',
          customerPhone: '+92 301 2244668',
          address: 'Street 12, DHA Phase 6',
          latitude: 24.8138,
          longitude: 67.0654,
          items: ['2x Zinger Burger', '1x Fries'],
          amount: 8.50,
          distanceKm: 2.4,
          restaurantName: assignedRestaurantName,
        ),
        RiderDelivery(
          id: '#R-105',
          customerName: 'Bilal Ahmed',
          customerPhone: '+92 302 8877665',
          address: 'Block B, Gulshan-e-Iqbal',
          latitude: 24.9225,
          longitude: 67.0921,
          items: ['Family Pizza', '2x Drinks'],
          amount: 11.75,
          distanceKm: 4.1,
          restaurantName: assignedRestaurantName,
        ),
        RiderDelivery(
          id: '#R-106',
          customerName: 'Areeba Noor',
          customerPhone: '+92 300 1122337',
          address: 'Clifton Block 5',
          latitude: 24.8051,
          longitude: 67.0317,
          items: ['1x Pasta Alfredo'],
          amount: 6.25,
          distanceKm: 3.3,
          restaurantName: assignedRestaurantName,
        ),
      ]);

    completedDeliveries
      ..clear()
      ..addAll([
        RiderDelivery(
          id: '#R-102',
          customerName: 'Hassan Ali',
          customerPhone: '+92 333 4422110',
          address: 'PECHS Block 2',
          latitude: 24.8672,
          longitude: 67.0564,
          items: ['1x Club Sandwich'],
          amount: 5.80,
          distanceKm: 1.8,
          restaurantName: assignedRestaurantName,
          status: 'delivered',
        ),
        RiderDelivery(
          id: '#R-101',
          customerName: 'Maria Iqbal',
          customerPhone: '+92 321 9080706',
          address: 'North Nazimabad',
          latitude: 24.9278,
          longitude: 67.0417,
          items: ['2x Shawarma'],
          amount: 4.70,
          distanceKm: 2.0,
          restaurantName: assignedRestaurantName,
          status: 'delivered',
        ),
      ]);

    activeDelivery = RiderDelivery(
      id: '#R-103',
      customerName: 'Ahmed Raza',
      customerPhone: '+92 300 4455661',
      address: 'Bahadurabad Main Road',
      latitude: 24.8820,
      longitude: 67.0671,
      items: ['1x Deal Box', '1x Coke'],
      amount: 9.40,
      distanceKm: 2.9,
      restaurantName: assignedRestaurantName,
      status: 'picked',
    );
  }
}
