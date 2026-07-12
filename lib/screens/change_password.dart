import 'package:firebaselogin/firebase/auth_service.dart';
import 'package:firebaselogin/screens/mytext.dart';
import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});

  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Password"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [

              mytextfield(
                controller: currentController,
                hinttext: "Current Password",
                prefixicon: Icons.lock,
                Validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter current password";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              mytextfield(
                controller: newController,
                hinttext: "New Password",
                prefixicon: Icons.lock_outline,
                Validator: (value) {
                  if (value!.length < 6) {
                    return "Minimum 6 characters";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              mytextfield(
                controller: confirmController,
                hinttext: "Confirm Password",
                prefixicon: Icons.password,
                Validator: (value) {
                  if (value != newController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {

                    if (formKey.currentState!.validate()) {

                      authService.changePassword(
                        currentController.text,
                        newController.text,
                      );

                    }

                  },
                  child: const Text("Change Password"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}