import 'package:cloud_firestore/cloud_firestore.dart';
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
      await _googleSignIn.signOut();
    } catch (e) {
      // Ignore sign-out cleanup failures and still clear local user state.
    }
    currentUser = UserModel();
  }

  bool get currentUserRequiresPassword {
    final user = _auth.currentUser;
    if (user == null) return false;
    return user.providerData
        .any((provider) => provider.providerId == 'password');
  }

  Future<String> deleteAccount({String? password}) async {
    final user = _auth.currentUser;
    if (user == null) {
      return 'No signed-in account was found.';
    }

    try {
      await _reauthenticateForDeletion(user, password);
      await _deleteAssociatedUserData(user.uid);
      await user.delete();
      await _googleSignIn.signOut();
      currentUser = UserModel();
      return '';
    } on FirebaseAuthException catch (error) {
      if (error.code == 'requires-recent-login') {
        return 'Please log out, sign in again, then try deleting your account.';
      }
      return error.message ?? error.code;
    } catch (error) {
      return 'Unable to delete account right now. Please try again or contact support.';
    }
  }

  Future<void> _reauthenticateForDeletion(User user, String? password) async {
    final providerIds =
        user.providerData.map((provider) => provider.providerId).toSet();

    if (providerIds.contains('password')) {
      if (password == null || password.trim().isEmpty) {
        throw FirebaseAuthException(
          code: 'missing-password',
          message: 'Enter your password to delete this account.',
        );
      }
      final credential = EmailAuthProvider.credential(
        email: user.email ?? currentUser.email,
        password: password.trim(),
      );
      await user.reauthenticateWithCredential(credential);
      return;
    }

    if (providerIds.contains('google.com')) {
      final googleAccount = await _googleSignIn.signIn();
      if (googleAccount == null) {
        throw FirebaseAuthException(
          code: 'reauthentication-cancelled',
          message: 'Google sign-in is required to confirm account deletion.',
        );
      }
      final googleAuth = await googleAccount.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await user.reauthenticateWithCredential(credential);
    }
  }

  Future<void> _deleteAssociatedUserData(String userId) async {
    final db = FirebaseFirestore.instance;

    await _deleteQuery(
        db.collection('reviews').where('userId', isEqualTo: userId));
    await _deleteQuery(
      db.collection('reviews').where('restaurantId', isEqualTo: userId),
    );
    await _deleteQuery(
      db
          .collection('notifications')
          .where('recipientUserId', isEqualTo: userId),
    );
    await _deleteQuery(
        db.collection('items').where('restaurantId', isEqualTo: userId));
    await _deleteQuery(
        db.collection('deals').where('restaurantId', isEqualTo: userId));

    await _updateQuery(
      db.collection('k_orders').where('userId', isEqualTo: userId),
      const {
        'userId': '',
        'userName': 'Deleted User',
        'userEmail': '',
        'address': '',
      },
    );
    await _updateQuery(
      db.collection('k_orders').where('restaurantId', isEqualTo: userId),
      const {
        'restaurantId': '',
        'restaurantName': 'Deleted Restaurant',
      },
    );
    await _updateQuery(
      db.collection('k_transactions').where('userId', isEqualTo: userId),
      const {
        'userId': '',
        'userName': 'Deleted User',
      },
    );
    await _updateQuery(
      db.collection('k_transactions').where('restaurantId', isEqualTo: userId),
      const {
        'restaurantId': '',
        'restaurantName': 'Deleted Restaurant',
      },
    );

    await db
        .collection('k_restaurant_revenue')
        .doc(userId)
        .delete()
        .catchError((_) {});
    await Get.find<FirestoreServices>().deleteUser(userId);
  }

  Future<void> _deleteQuery(Query<Map<String, dynamic>> query) async {
    final snapshot = await query.get();
    for (final doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  Future<void> _updateQuery(
    Query<Map<String, dynamic>> query,
    Map<String, Object?> data,
  ) async {
    final snapshot = await query.get();
    for (final doc in snapshot.docs) {
      await doc.reference.set(data, SetOptions(merge: true));
    }
  }

  String _mapUserType() {
    if (userType == 0) return "customer";
    if (userType == 1) return "restaurant";
    return "customer";
  }
}
