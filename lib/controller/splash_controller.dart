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

    await Future.delayed(const Duration(seconds: 2));

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.main_menu);
    } else {
      Get.offAllNamed(Routes.login_page);
    }
  }
}
