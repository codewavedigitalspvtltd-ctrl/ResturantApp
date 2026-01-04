import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/services/api.dart';
import 'package:foodapp/services/global.dart';


class FirestoreServices {
  final FirestoreApi _instance = FirestoreApi();
  FirebaseFirestore i = FirebaseFirestore.instance;
  Future<String> getFcm(String userId) async {
    DocumentSnapshot<Map<String, dynamic>> temp =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();
    try {
      return temp['fcm'] ?? "";
    } catch (_) {
      return "";
    }
  }

  registerUser() async {
    await _instance.postANode(
        path: 'users/${currentUser.id}', data: currentUser.toJSON());
  }

  updateUser(UserModel user) async {
    await _instance.updateANode(path: 'users/${user.id}', data: user.toJSON());
  }

  Future<bool> checkEmailExist(String email) async {
    try {
      List<MyResponse> list = await _instance.fetchCollection(
          path: 'users', filter: {'email': email.toLowerCase()});
      if (list.isEmpty) {
        return false;
      } else {
        return true;
      }
    } catch (e) {
      print(e);
      return true;
    }
  }

  Future<void> deleteUser(String uId) async {
    await _instance.deleteANode(path: 'users/$uId');
  }

  Future<UserModel?> getUser(String uId) async {
    MyResponse response = await _instance.fetchANode(path: 'users/$uId');
    if (response.success) {
      return UserModel.toModel(response.data);
    }
    return null;
  }

  List<String> generateArray(String name, [bool subSearch = false]) {
    name = name.toLowerCase();
    List<String> list = [];
    for (int i = 0; i < name.length; i++) {
      list.add(name.substring(0, i + 1));
    }
    if (subSearch) {
      for (String test in name.split(' ')) {
        for (int i = 0; i < test.length; i++) {
          list.add(test.substring(0, i + 1));
        }
      }
    }
    return list;
  }
}
