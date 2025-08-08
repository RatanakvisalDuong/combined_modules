import 'package:combined_modules/shared/native_bridge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key, required this.title});
  final String title;

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () => NativeBridge.goBackToNative(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            InkWell(
              onTap: () => Get.toNamed('/module_a/home'),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                color: Colors.blue,
                child: Text(
                  'Go to Module A',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            InkWell(
              onTap: () => Get.toNamed('/module_b/home'),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                color: Colors.green,
                child: Text(
                  'Go to Module B',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}