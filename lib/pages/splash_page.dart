import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/controller/splash_controller.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  // Controller langsung jalan dan mengecek token
  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF6B2C),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ikon di dalam lingkaran putih
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.restaurant_menu,
                size: 50,
                color: Color(0xFFFF6B2C),
              ),
            ),
            const SizedBox(height: 32),
            // Indikator loading
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
