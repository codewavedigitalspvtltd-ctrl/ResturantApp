import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<bool> googleLogin(BuildContext context) async {
    try {
      // Attempt Google Sign-In
      GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
      if (googleSignInAccount != null) {
        // Authenticate the Google user
        GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        AuthCredential authCredential = GoogleAuthProvider.credential(
          accessToken: googleSignInAuthentication.accessToken,
          idToken: googleSignInAuthentication.idToken,
        );
        User? user = (await _auth.signInWithCredential(authCredential)).user;

        if (user == null) {
          return false; // Failed to sign in
        } else {
          // Populate currentUser information
          currentUser.name = googleSignInAccount.displayName ?? "";
          currentUser.loginType = "google";
          currentUser.email = googleSignInAccount.email;
          currentUser.profileImg = googleSignInAccount.photoUrl ?? "";
          currentUser.id = user.uid;
          currentUser.userType = _mapUserType();
          // Check if user exists in Firestore
          final userDoc = await Get.find<FirestoreServices>()
              .getUser(user.uid); // Add a method to check the user profile

          if (userDoc == null) {
            // Call registerUser only if the user does not exist
            await Get.find<FirestoreServices>().registerUser();
          }
          return true;
        }
      } else {
        return false; // User canceled the sign-in
      }
    } catch (e) {
      return false;
    }
  }

  Future<String> emailSignIn(String email, String password) async {
    String formattedEmail =
        email.contains("@gmail.com") ? email : "$email@gmail.com";
    try {
      UserCredential fbUser = await _auth.signInWithEmailAndPassword(
          email: formattedEmail, password: password);
      if (fbUser.user != null) {
        currentUser.id = fbUser.user?.uid ?? "";
        return "";
      }
      return "error";
    } on FirebaseAuthException catch (error) {
      _auth.signOut();
      return error.message ?? error.code;
    }
  }

  Future<void> checkUser() async {
    currentUser.id = _auth.currentUser?.uid ?? "";
  }

  Future<String> emailSignUp() async {
    try {
      UserCredential fbUser = await _auth.createUserWithEmailAndPassword(
          email: currentUser.email, password: currentUser.initialPassword);
      if (fbUser.user != null) {
        currentUser.id = fbUser.user!.uid;
        return "";
      }
      return "error";
    } on FirebaseAuthException catch (error) {
      return error.code;
    }
  }

  Future<String> forgetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return "";
    } on FirebaseAuthException catch (error) {
      return error.message ?? error.code;
    }
  }

  Future<void> logOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      // Ignore sign-out cleanup failures and still clear local user state.
    }
    currentUser = UserModel();
  }

  String _mapUserType() {
    if (userType == 0) return "customer";
    if (userType == 1) return "restaurant";
    return "customer";
  }
}
