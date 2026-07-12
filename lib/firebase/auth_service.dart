import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebaselogin/screens/home.dart';
import 'package:firebaselogin/screens/login.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AuthService {
  //object
  FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseFirestore _db = FirebaseFirestore.instance;

  //register
  register(String name, email, password) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    _db.collection('students').doc(userCredential.user!.uid).set({
      'id': userCredential.user!.uid,
      'name': name,
      'email': email,
      'isVerified': false,
    });
    await userCredential.user!.sendEmailVerification();
    Get.snackbar("Notification", "Verification sent to you email address");
    Get.to(loginScreen());
  }

  //login
  login(String email, password) async {
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    try {
      if (userCredential.user!.emailVerified == false) {
        Get.snackbar("Alert", "First you Verified your Email");
      } else {
        _db.collection('students').doc(userCredential.user!.uid).update({
          'isVerified': true,
        });
        Get.offAll(HomeScreen());
        Get.snackbar("Welcome", "you Logged In As $email");
      }
    } catch (e) {
      print("Error $e");
    }
  }

  //logout
  logout() async {
    _auth.signOut();
    Get.offAll(loginScreen());
  }

  //forget password
  forget(String email) async {
    await _auth.sendPasswordResetEmail(email: email);

    Get.snackbar("Forget Password", "Check Email");
  }

  // Change Password
  changePassword(String currentPassword, String newPassword) async {
    try {
      User? user = _auth.currentUser;
      print("User Email: ${user?.email}");
      print("Current Password: $currentPassword");
      print("New Password: $newPassword");
      if (user == null) {
        Get.snackbar("Error", "User not logged in");
        return;
      }

      AuthCredential credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );

      // Re-authenticate
      await user.reauthenticateWithCredential(credential);
      print("Reauthentication Success");
      // Update Password
      await user.updatePassword(newPassword);

      Get.snackbar("Success", "Password changed successfully");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Something went wrong");
    }
  }
}
