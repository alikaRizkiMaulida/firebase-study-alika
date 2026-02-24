import 'package:flutter/material.dart';
import 'package:flutter_firebase/auth_controller.dart';
import 'package:get/get.dart';

class VerifyEmailView extends StatelessWidget {
  final AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Check your email for verification link"),
            ElevatedButton(
              onPressed: () async {
                bool verified = await authController.checkEmailVerified();

                if (verified) {
                  Get.offAllNamed("/home");
                } else {
                  Get.snackbar(
                    "Not Verified",
                    "Please verify your email first",
                  );
                }
              },
              child: Text("I have verified"),
            ),
          ],
        ),
      ),
    );
  }
}
