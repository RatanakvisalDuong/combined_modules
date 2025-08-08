import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String message = '';

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();

    onClick() {
      Get.put(UserController()).email.value = emailController.text;
      Get.put(UserController()).name.value = nameController.text;
      nameController.clear();
      emailController.clear();
      Get.toNamed('/module_a/home2');
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Module A - Counter Example'),
        backgroundColor: Colors.white,
        leading: BackButton(
          color: Colors.black,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Text(
            message,
            style: const TextStyle(fontSize: 20, color: Colors.red),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => onClick(),
            child: const Text(
              'Go to Login Page',
              style: TextStyle(fontSize: 20, color: Colors.blue),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: emailController,
            key: const Key('email_input'),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter your email',
            ),
            onChanged: (value) => emailController.text = value,
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: nameController,
            key: const Key('name_input'),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter your name',
            ),
            onChanged: (value) => nameController.text = value,
          ),
        ],
      ),
    );
  }
}