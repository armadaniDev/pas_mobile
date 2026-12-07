import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pas_mobile/routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    cekToken();
  }

  Future<void> cekToken() async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    // Jeda splash screen 2 detik
    await Future.delayed(const Duration(seconds: 2));

    // Navigasi berdasarkan ketersediaan token (ganti nama route sesuai proyekmu)
    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.main_menu);
      // Atau kalau tanpa named route: Get.offAll(() => const HomePage());
    } else {
      Get.offAllNamed(Routes.login_page);
      // Atau kalau tanpa named route: Get.offAll(() => const LoginPage());
    }
  }
}
