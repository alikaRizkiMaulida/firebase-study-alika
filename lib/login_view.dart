import 'package:flutter/material.dart';
import 'package:flutter_firebase/auth_controller.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  final AuthController authController = Get.find();
  final emailC = TextEditingController();
  final passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            TextField(controller: emailC),
            TextField(controller: passC, obscureText: true),
            ElevatedButton(
              onPressed: () {
                authController.login(emailC.text, passC.text);
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
