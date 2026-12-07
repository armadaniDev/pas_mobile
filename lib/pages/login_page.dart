import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/components/custom_textfield.dart';
import 'package:pas_mobile/controller/login_page_controller.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final LoginPageController controller = Get.put(LoginPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Background gradient oranye 2 warna.
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF8A3D), Color(0xFFFF6B2C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          // Center + scroll supaya form di tengah dan aman saat keyboard muncul.
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.restaurant_menu,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Selamat Datang",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Silakan masuk untuk memesan",
                      style: TextStyle(fontSize: 13, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    _kartuForm(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Card putih berisi form login.
  Widget _kartuForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Komponen input sudah punya jarak bawah 16, jadi tanpa SizedBox tambahan.
          CustomTextfield(
            myHint: "Username",
            txtController: controller.txtUsername,
          ),
          CustomTextfield(
            myHint: "Password",
            txtController: controller.txtPassword,
          ),
          // Tombol tetap memanggil controller.Login() seperti versi asli.
          Obx(
            () => controller.isLoading.value
                ? const SizedBox(
                    height: 48,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => controller.Login(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B2C),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Login"),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
