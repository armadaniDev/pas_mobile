import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/controller/cart_controller.dart';
import 'package:pas_mobile/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

const warnaUtama = Color(0xFFFF6B2C);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Akun', style: TextStyle(fontSize: 18)),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),

          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: warnaUtama,
              child: Text(
                'M',
                style: TextStyle(fontSize: 32, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Muhammad Armadani',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              '11 PPLG 2 / 28',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),

          // Daftar menu
          _buildMenu(
            icon: Icons.person_outline,
            title: 'Ubah profil',
            onTap: () => Get.snackbar('Info', 'Ubah profil'),
          ),
          _buildMenu(
            icon: Icons.receipt_long_outlined,
            title: 'Riwayat pesanan',
            onTap: () => Get.snackbar('Info', 'Riwayat pesanan'),
          ),
          _buildMenu(
            icon: Icons.help_outline,
            title: 'Bantuan',
            onTap: () => Get.snackbar('Info', 'Bantuan'),
          ),
          const Divider(),

          // Logout
          _buildMenu(
            icon: Icons.logout,
            title: 'Logout',
            warna: Colors.red,
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  Widget _buildMenu({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color warna = Colors.black87,
  }) {
    return ListTile(
      leading: Icon(icon, color: warna),
      title: Text(title, style: TextStyle(color: warna, fontSize: 15)),
      onTap: onTap,
    );
  }

    // Logout: hapus token dan kosongkan keranjang, lalu kembali ke login.
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');

    final cart = Get.find<CartController>();
    cart.items.clear();
    cart.diskonDipilih.clear();

    Get.offAllNamed(Routes.login_page);
  }
}
