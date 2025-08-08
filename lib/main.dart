import 'dart:developer';
import 'package:combined_modules/modules/main_home.dart';
import 'package:combined_modules/modules/module_b/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'modules/module_a/screens/home_page.dart';
import 'modules/module_a/screens/home_page_2.dart';

@pragma('vm:entry-point')
void main() {
  runApp(const MyApp());
}

@pragma('vm:entry-point')
void flutterMain() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Combined Flutter Module',
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/main',
      routes: {
        '/main': (context) => const MainHome(title: 'Main Module'),
        '/module_a/home': (context) => const HomePage(),
        '/module_a/home2': (context) => const HomePage2(),
        '/module_b/home': (context) => const ModuleBHome(title: 'Module B Home'),
      },
    );
  }
}