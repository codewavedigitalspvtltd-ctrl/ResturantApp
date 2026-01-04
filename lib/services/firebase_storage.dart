import 'dart:developer';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class FireStorageServices {
  FirebaseStorage storage = FirebaseStorage.instance;

  Future<String> uploadPic(String folder, File image) async {
    String link = "";
    try {
      if (image.path == "") return link;
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(
        await image.readAsBytes(),
        SettableMetadata(contentType: 'image/jpeg'),
      );
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showInfo(_.toString());
    }
    return link;
  }

  Future<String> uploadFile(String folder, File image) async {
    String link = "";
    try {
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(await image.readAsBytes());
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showInfo(_.toString());
    }
    return link;
  }
}
