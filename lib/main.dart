import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/routes.dart';
import 'package:pas_mobile/controller/cart_controller.dart';

void main() {
  Get.put(CartController(), permanent: true);
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "PAS MOBILE",
      initialRoute: Routes.splash_screen,
      getPages: Routes.myPages,
    );
  }
}
