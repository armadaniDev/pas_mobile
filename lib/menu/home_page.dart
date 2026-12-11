import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/components/cart_popup.dart';
import 'package:pas_mobile/components/food_card.dart';
import 'package:pas_mobile/controller/cart_controller.dart';
import 'package:pas_mobile/controller/list_makanan_controller.dart';
import 'package:pas_mobile/controller/login_page_controller.dart';
import 'package:pas_mobile/models/makanan_model.dart';
import 'package:pas_mobile/routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final listController = Get.put(ListMakananController());
  final cartController = Get.find<CartController>();

  String get namaPengguna {
    if (!Get.isRegistered<LoginPageController>()) return 'Foodies';
    final nama = Get.find<LoginPageController>().txtUsername.text.trim();
    return nama.isEmpty ? 'Foodies' : nama;
  }

  void tambahKeKeranjang(MakananModel makanan) {
    cartController.tambah(makanan);
    Get.snackbar(
      'Masuk keranjang',
      '${makanan.namaMakanan} ditambahkan',
      duration: const Duration(seconds: 1),
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, $namaPengguna',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Mau makan apa hari ini?',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Obx(
                    () => Badge.count(
                      count: cartController.jumlahItem,
                      isLabelVisible: cartController.jumlahItem > 0,
                      child: IconButton(
                        tooltip: 'Keranjang',
                        icon: const Icon(Icons.shopping_cart_outlined),
                        onPressed: () => CartPopup.show(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: daftarMenu()),
          ],
        ),
      ),
    );
  }

  // Grid 2 kolom berisi card makanan.
  Widget daftarMenu() {
    return Obx(
      () => GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: listController.listMakanan.length,
        itemBuilder: (context, index) {
          final makanan = listController.listMakanan[index];
          return FoodCard(
            makanan: makanan,
            onTap: () => Get.toNamed(Routes.detail_makanan, arguments: makanan),
            onAdd: () => tambahKeKeranjang(makanan),
          );
        },
      ),
    );
  }
}
