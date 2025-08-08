import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import '../../../shared/native_bridge.dart';

class HomePage2 extends StatelessWidget {
  const HomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Module A - Page 2'),
        backgroundColor: Colors.white,
        leading: BackButton(
          color: Colors.black,
          onPressed: () => NativeBridge.goBackToNative(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
              'Email: ${userController.email.value}',
              style: const TextStyle(fontSize: 20),
            )),
            const SizedBox(height: 10),
            Obx(() => Text(
              'Name: ${userController.name.value}',
              style: const TextStyle(fontSize: 20),
            )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Go Back'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}