import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/storage_service.dart';

class SplashController {
  Future<void> navigate(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    bool isLoggedIn = await StorageService.isLoggedIn();

    if (!context.mounted) return;

    if (isLoggedIn) {
      context.go("/home");
    } else {
      context.go("/login");
    }
  }
}
