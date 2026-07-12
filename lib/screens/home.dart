import 'package:firebaselogin/firebase/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:firebaselogin/screens/change_password.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  AuthService _authService = AuthService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            onPressed: () {
              Get.defaultDialog(
                title: "Logout?",
                content: Text("Are you sure you want to logout?"),
                textConfirm: "yes",
                textCancel: "No",
                onCancel: () {
                  Get.back();
                },
                onConfirm: () {
                  _authService.logout();
                },
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Get.to(() => ChangePasswordScreen());
          },
          child: const Text("Change Password"),
        ),
      ),
    );
  }
}
