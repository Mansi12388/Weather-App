import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'routes/app_router.dart';
import 'services/sqlite_database_service.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Sqflite Database
  await DatabaseService.instance.database;

  // Check Login Status
  bool isLoggedIn = await StorageService.isLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router(isLoggedIn);

    return GetMaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Weather App',

      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
    );
  }
}
