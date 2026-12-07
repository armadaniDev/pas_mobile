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

  // Nama dari akun yang login, fallback "Foodies".
  String get namaPengguna {
    if (!Get.isRegistered<LoginPageController>()) return 'Foodies';
    final nama = Get.find<LoginPageController>().txtUsername.text.trim();
    return nama.isEmpty ? 'Foodies' : nama;
  }

  // Tombol di card: hanya menambah keranjang, tidak pindah halaman.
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
            // Header: sapaan + ikon keranjang dengan badge.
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

  // Grid 2 kolom, otomatis rebuild saat daftar menu berubah.
  Widget daftarMenu() {
    return Obx(() {
      if (listController.listMakanan.isEmpty) {
        return const _EmptyState(
          icon: Icons.restaurant_outlined,
          judul: 'Menu kosong',
          keterangan: 'Belum ada makanan yang bisa dipesan.',
        );
      }

      return GridView.builder(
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
            onTap: () =>
                Get.toNamed(Routes.detail_makanan, arguments: makanan),
            onAdd: () => tambahKeKeranjang(makanan),
          );
        },
      );
    });
  }
}

// Empty state dipakai hanya di halaman ini, jadi digabung ke sini.
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String keterangan;

  const _EmptyState({
    required this.icon,
    required this.judul,
    required this.keterangan,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              keterangan,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
