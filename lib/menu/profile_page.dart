import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/controller/cart_controller.dart';
import 'package:pas_mobile/controller/login_page_controller.dart';
import 'package:pas_mobile/routes.dart';

// Warna utama aplikasi, ditulis langsung tanpa file tema.
const warnaUtama = Color(0xFFFF6B2C);

// ================= KODE LAMA (clone Spotify) — disimpan sebagai komentar =================
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// 
// class ProfilePage extends StatelessWidget {
//   ProfilePage({super.key});
// 
//   final Color bgColor = const Color(0xFF0F0F0F);
//   final Color textGrey = const Color(0xFFAAAAAA);
// 
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgColor,
//       appBar: AppBar(
//         backgroundColor: bgColor,
//         foregroundColor: Colors.white,
//         centerTitle: true,
//         title: const Text("Akun", style: TextStyle(fontSize: 18)),
//       ),
//       body: ListView(
//         children: [
//           const SizedBox(height: 16),
// 
//           const Center(
//             child: CircleAvatar(
//               radius: 40,
//               backgroundColor: Colors.deepOrange,
//               child: Text(
//                 "D",
//                 style: TextStyle(fontSize: 32, color: Colors.white),
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Center(
//             child: Text(
//               "Muhammad Armadani",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Center(
//             child: Text(
//               "11 PPLG 2 / 28",
//               style: TextStyle(color: textGrey, fontSize: 14),
//             ),
//           ),
// 
//           const SizedBox(height: 16),
// 
//           Center(
//             child: OutlinedButton(
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: Colors.white,
//                 side: const BorderSide(color: Colors.white24),
//                 shape: const StadiumBorder(),
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 10,
//                 ),
//               ),
//               onPressed: () => Get.snackbar("Info", "Kelola Akun Google"),
//               child: const Text("halo halo ho"),
//             ),
//           ),
// 
//           const SizedBox(height: 16),
//           const Divider(color: Colors.white12),
// 
//           _buildMenu(
//             icon: Icons.account_circle_outlined,
//             title: "Channel Anda",
//             onTap: () => Get.snackbar("Info", "Channel Anda"),
//           ),
//           _buildMenu(
//             icon: Icons.switch_account_outlined,
//             title: "Ganti akun",
//             onTap: () => Get.snackbar("Info", "Ganti akun"),
//           ),
//           _buildMenu(
//             icon: Icons.visibility_off_outlined,
//             title: "Aktifkan mode Samaran",
//             onTap: () => Get.snackbar("Info", "Mode Samaran"),
//           ),
//           const Divider(color: Colors.white12),
//           _buildMenu(
//             icon: Icons.workspace_premium_outlined,
//             title: "Dapatkan Music Premium",
//             onTap: () => Get.snackbar("Info", "Music Premium"),
//           ),
//           _buildMenu(
//             icon: Icons.headphones_outlined,
//             title: "Kontrol mendengarkan",
//             onTap: () => Get.snackbar("Info", "Kontrol mendengarkan"),
//           ),
//           _buildMenu(
//             icon: Icons.download_outlined,
//             title: "Download",
//             onTap: () => Get.snackbar("Info", "Download"),
//           ),
//           _buildMenu(
//             icon: Icons.settings_outlined,
//             title: "Setelan",
//             onTap: () => Get.snackbar("Info", "Setelan"),
//           ),
//           _buildMenu(
//             icon: Icons.help_outline,
//             title: "Bantuan dan masukan",
//             onTap: () => Get.snackbar("Info", "Bantuan dan masukan"),
//           ),
// 
//           const SizedBox(height: 24),
// 
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "Kebijakan Privasi",
//                 style: TextStyle(color: textGrey, fontSize: 12),
//               ),
//               Text("  •  ", style: TextStyle(color: textGrey)),
//               Text(
//                 "Persyaratan Layanan",
//                 style: TextStyle(color: textGrey, fontSize: 12),
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//         ],
//       ),
//     );
//   }
// 
//   Widget _buildMenu({
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.white),
//       title: Text(
//         title,
//         style: const TextStyle(color: Colors.white, fontSize: 15),
//       ),
//       onTap: onTap,
//     );
//   }
// }

// ================= KODE BARU =================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Nama dari akun yang login, fallback "Pelanggan".
  String get _nama {
    if (!Get.isRegistered<LoginPageController>()) return 'Pelanggan';
    final nama = Get.find<LoginPageController>().txtUsername.text.trim();
    return nama.isEmpty ? 'Pelanggan' : nama;
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Scaffold(
      body: ListView(
        children: [
          _header(context),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Ringkasan keranjang, ikut berubah karena dibungkus Obx.
                Obx(
                  () => Column(
                    children: [
                      _infoCard(
                        Icons.shopping_bag_outlined,
                        'Pesanan aktif',
                        '${cart.jumlahItem} item',
                      ),
                      const SizedBox(height: 12),
                      _infoCard(
                        Icons.receipt_long_outlined,
                        'Subtotal',
                        formatRupiah(cart.subtotal),
                      ),
                      const SizedBox(height: 12),
                      _infoCard(
                        Icons.payments_outlined,
                        'Total (PPN 5%)',
                        formatRupiah(cart.total),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => _konfirmasiLogout(cart),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Header gradient oranye, sama dengan halaman login.
  Widget _header(BuildContext context) {
    final nama = _nama;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.paddingOf(context).top + 24,
        24,
        24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF8A3D), Color(0xFFFF6B2C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Text(
              nama.substring(0, 1).toUpperCase(),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: warnaUtama,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            nama,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Pelanggan setia',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(IconData icon, String label, String nilai) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: warnaUtama),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
            Text(nilai, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  // Logout: kosongkan keranjang dulu, lalu kembali ke halaman login.
  Future<void> _konfirmasiLogout(CartController cart) async {
    final keluar = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Yakin ingin keluar? Keranjang akan dikosongkan.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Ya'),
          ),
        ],
      ),
    );
    if (keluar != true) return;

    cart.items.clear();
    cart.diskonDipilih.clear();
    Get.offAllNamed(Routes.login_page);
  }
}
