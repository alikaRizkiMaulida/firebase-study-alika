import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Rxn<User> firebaseUser = Rxn<User>();
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    firebaseUser.bindStream(_auth.authStateChanges());
    super.onInit();
  }

  // SIGN UP
  Future<void> signUp(String email, String password) async {
    try {
      isLoading.value = true;

      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await cred.user!.sendEmailVerification();

      Get.snackbar("Success", "Verification email sent");

      Get.offAllNamed("/verify-email");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  // LOGIN
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      UserCredential cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!cred.user!.emailVerified) {
        Get.defaultDialog(
          title: "Email Not Verified",
          middleText: "Please verify your email first.",
          textConfirm: "Resend",
          onConfirm: () async {
            await cred.user!.sendEmailVerification();
            Get.back();
            Get.snackbar("Sent", "Verification email resent");
          },
        );
        return;
      }

      Get.offAllNamed("/home");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", e.message ?? "");
    } finally {
      isLoading.value = false;
    }
  }

  // RESEND VERIFICATION
  Future<void> resendVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
      Get.back();
      Get.snackbar("Sent", "Verification email resent");
    } catch (e) {
      Get.snackbar("Error", "Too many requests. Try again later.");
    }
  }

  // CHECK EMAIL VERIFIED
  Future<bool> checkEmailVerified() async {
    await _auth.currentUser?.reload();
    return _auth.currentUser?.emailVerified ?? false;
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }
}
