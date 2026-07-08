import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../models/user_model.dart';
import '../services/sqlite_database_service.dart';
import '../services/storage_service.dart';

class LoginController extends GetxController {
  // Text Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Loading State
  RxBool isLoading = false.obs;

  Future<void> login(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Validation
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and password")),
      );

      return;
    }

    isLoading.value = true;

    try {
      // Check user from Sqflite
      UserModel? user = await DatabaseService.instance.loginUser(
        email,
        password,
      );

      if (user != null) {
        // Save login status
        await StorageService.saveLogin(user.email);

        // Clear text fields
        emailController.clear();
        passwordController.clear();

        // Navigate to Home
        if (context.mounted) {
          context.go("/home");
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Invalid Email or Password")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
