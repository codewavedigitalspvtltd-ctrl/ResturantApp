import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/services/auth.dart';
import 'package:foodapp/services/firebase_storage.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final usernameController = TextEditingController();

  var isPasswordHidden = true.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;
  var usernameError = ''.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<File?> getFile(
    String title,
    int type,
  ) async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(dialogTitle: title, type: FileType.values[type]);
    if (result != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  String? localImage;
  File? file;
  bool validateFields() {
    bool isValid = true;

    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      isValid = false;
    } else {
      emailError.value = '';
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      isValid = false;
    } else {
      passwordError.value = '';
    }

    return isValid;
  }

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController careIdController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController offerController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();
  final TextEditingController aboutController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  // Other Variables
  File? profileImage;
  String profileImagePath = '';
  PageController pageController = PageController(initialPage: 0);
  PageController secondaryPageController = PageController(initialPage: 0);
  DateTime selectedDate = DateTime(2020);
  bool termsAccepted = false;
  int currentPageIndex = 0;
  int currentTabIndex = 0;
  String countryName = '';
  String countryFlag = '';
  File? uploadedFile;
  // FilePickerResult? filePickerResult;
  bool isUser = false;
  bool isPartner = false;
  bool isFocused = false;
  String cvPath = '';
  gmailLogin(context) async {
    EasyLoading.show();
    bool value = await Get.find<AuthServices>().googleLogin(context);
    if (value) {
      EasyLoading.dismiss();
      UserModel? user =
          await Get.find<FirestoreServices>().getUser(currentUser.id);

      if (user == null) {
        currentUser.userType == "customer"
            ? Get.offAll(const BottomNavUser())
            : Get.offAll(const BottomNavRes());

        update();
      } else {
        currentUser = user;
        currentUser.userType == "customer"
            ? Get.offAll(const BottomNavUser())
            : Get.offAll(const BottomNavRes());

        update();
      }
    } else {
      EasyLoading.showInfo('Error in Login'.tr);
    }
  }

  Future<void> signUp() async {
    if (emailController.text.isEmpty) {
      EasyLoading.showInfo('Enter Email');
      return;
    }
    bool emailExists = await Get.find<FirestoreServices>()
        .checkEmailExist(emailController.text);
    if (emailExists) {
      EasyLoading.showInfo('Email already exists');
      return;
    }
    if (!emailController.text.isEmail) {
      EasyLoading.showInfo('Enter a valid email address');
      return;
    }
    if (file == null) {
      EasyLoading.showInfo('Please select a profile image');
      return;
    }
    // if (nameController.text.isEmpty) {

    if (!validatePassword(passwordController.text)) {
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      EasyLoading.showInfo('Passwords do not match');
      return;
    }

    currentUser.email = emailController.text;
    currentUser.initialPassword = passwordController.text;
    currentUser.name = nameController.text;
    currentUser.profileImg =
        await Get.find<FireStorageServices>().uploadPic('profile', file!);
    EasyLoading.show();
    String str = await Get.find<AuthServices>().emailSignUp();
    EasyLoading.dismiss();
    if (str == "") {
      await Get.find<FirestoreServices>().registerUser();
      currentUser =
          await Get.find<FirestoreServices>().getUser(currentUser.id) ??
              UserModel();

      userType == 0
          ? Get.offAll(const BottomNavUser())
          : Get.offAll(const BottomNavRes());
    } else {
      EasyLoading.showInfo(str);
    }

    EasyLoading.dismiss();
    print(currentUser.id);
  }

  bool validateFieldsSignUp() {
    bool isValid = true;

    if (usernameController.text.trim().isEmpty) {
      usernameError.value = 'Username is required';
      isValid = false;
    } else {
      usernameError.value = '';
    }

    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      isValid = false;
    } else {
      emailError.value = '';
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      isValid = false;
    } else {
      passwordError.value = '';
    }

    if (confirmPasswordController.text != passwordController.text) {
      confirmPasswordError.value = 'Passwords do not match';
      isValid = false;
    } else {
      confirmPasswordError.value = '';
    }

    return isValid;
  }

  bool validatePassword(String password) {
    final hasUppercase = RegExp(r'[A-Z]');
    final hasLowercase = RegExp(r'[a-z]');
    final hasSpecialChar = RegExp(r'[@#\$%\^&\*\!\?]');
    final hasMinLength = password.length >= 8;

    if (!hasMinLength) {
      EasyLoading.showInfo("Password must be at least 8 characters long");
      return false;
    }
    if (!hasUppercase.hasMatch(password)) {
      EasyLoading.showInfo(
          "Password must contain at least one uppercase letter");
      return false;
    }
    if (!hasLowercase.hasMatch(password)) {
      EasyLoading.showInfo(
          "Password must contain at least one lowercase letter");
      return false;
    }
    if (!hasSpecialChar.hasMatch(password)) {
      EasyLoading.showInfo(
          "Password must contain at least one special character like @, #, etc.");
      return false;
    }
    return true;
  }

  Future<void> loginUser() async {
    if (emailController.text.isEmpty) {
      EasyLoading.showInfo('Enter Email Address');
      return;
    }
    if (!emailController.text.isEmail) {
      EasyLoading.showInfo('Enter Valid Email');
      return;
    }
    if (passwordController.text.isEmpty) {
      EasyLoading.showInfo('Enter Password');
      return;
    }
    EasyLoading.show();
    String response = await Get.find<AuthServices>()
        .emailSignIn(emailController.text, passwordController.text);
    if (response.isEmpty) {
      currentUser =
          await Get.put(FirestoreServices()).getUser(currentUser.id) ??
              UserModel();
      currentUser.userType != "restaurant"
          ? Get.offAll(const BottomNavUser())
          : Get.offAll(const BottomNavRes());
      EasyLoading.dismiss();
    } else {
      EasyLoading.showInfo("Wrong Credentials");
    }
  }

  Future<bool> sendEmailVerification() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        return false;
      }
      await user.sendEmailVerification();
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> checkEmailVerification() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        return false;
      }
      await user.reload();
      return user.emailVerified;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> resetPassword() async {
    if (emailController.text.isEmpty) {
      EasyLoading.showInfo('Enter Email Address');
      return;
    }
    if (!emailController.text.isEmail) {
      EasyLoading.showInfo('Enter Valid Email');
      return;
    }
    EasyLoading.show();
    String response =
        await Get.find<AuthServices>().forgetPassword(emailController.text);
    if (response.isEmpty) {
      EasyLoading.dismiss();
      EasyLoading.showInfo('Check Your Email');
      Get.back();
    } else {
      EasyLoading.showInfo(response);
    }
  }
}
