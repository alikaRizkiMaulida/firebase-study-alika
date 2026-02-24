import 'package:flutter/material.dart';
import 'package:flutter_firebase/auth_controller.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  final AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home View"),
        actions: [
          IconButton(
            onPressed: () => authController.logout(),
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(child: Text("User Logged In")),
    );
  }
}
