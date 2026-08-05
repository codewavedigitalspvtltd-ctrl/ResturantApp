import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String id = '';
  String name = '';
  String email = '';
  String profileImg = '';
  String coverImg = '';
  String initialPassword = '';
  String loginType = '';
  String userType = ''; //customer, restaurant, or rider
  String phone = '';
  String address = '';
  GeoPoint? location;
  UserModel();

  UserModel.toModel(Map<String, dynamic> json) {
    id = json['id'] ?? '';

    name = json['name'] ?? '';
    coverImg = json['coverImg'] ?? '';
    userType = json['userType'] ?? '';
    email = json['email'] ?? '';
    profileImg = json['profileImg'] ?? '';
    phone = json['phone'] ?? '';
    address = json['address'] ?? '';
    location = json['location'] ?? const GeoPoint(0.0, 0.0);
    loginType = json['loginType'] ?? '';
  }

  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'location': location,
      'address': address,
      'userType': userType,
      'name': name,
      'email': email,
      'profileImg': profileImg,
      'phone': phone,
      'coverImg': coverImg,
    };
  }
}
