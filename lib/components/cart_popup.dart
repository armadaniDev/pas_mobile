import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/controller/cart_controller.dart';
import 'package:pas_mobile/models/cart_item_model.dart';
import 'package:pas_mobile/models/diskon_model.dart';

// Warna utama aplikasi, ditulis langsung tanpa file tema.
const warnaUtama = Color(0xFFFF6B2C);

class CartPopup extends StatelessWidget {
  const CartPopup({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const CartPopup(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return SafeArea(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(cart),
              const Divider(height: 16),
              if (cart.items.isEmpty) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 48,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text("Keranjang masih kosong"),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: warnaUtama,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text("Tutup"),
                ),
              ] else ...[
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      ...cart.items.map((item) => _itemRow(cart, item)),
                      const Divider(height: 24),
                      const Text(
                        "Diskon",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      ...cart.daftarDiskon.map(
                        (diskon) => _diskonTile(cart, diskon),
                      ),
                      const Divider(height: 24),
                      _ringkasan(cart),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: warnaUtama,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text("Tutup"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: cart.checkout,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: warnaUtama,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text("Checkout"),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        }),
      ),
    );
  }

  Widget _header(CartController cart) {
    return Row(
      children: [
        const Icon(Icons.shopping_cart),
        const SizedBox(width: 8),
        const Text(
          "Keranjang",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        Text("${cart.jumlahItem} item"),
      ],
    );
  }

  Widget _itemRow(CartController cart, CartItemModel item) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(item.makanan.namaMakanan),
      subtitle: Text(
        "${formatRupiah(item.hargaSatuan)} x ${item.qty} = "
        "${formatRupiah(item.subtotal)}",
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => cart.kurangQty(item),
          ),
          Text("${item.qty}"),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => cart.tambahQty(item),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => cart.hapus(item),
          ),
        ],
      ),
    );
  }

  Widget _diskonTile(CartController cart, DiskonModel diskon) {
    final berlaku = diskon.berlaku(cart.subtotal);

    return CheckboxListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      value: cart.diskonDipilih.contains(diskon),
      onChanged: berlaku ? (_) => cart.toggleDiskon(diskon) : null,
      title: Text(diskon.nama),
      subtitle: Text(
        berlaku ? diskon.keterangan : "${diskon.keterangan} (belum memenuhi)",
      ),
    );
  }

  Widget _ringkasan(CartController cart) {
    return Column(
      children: [
        _baris("Subtotal", formatRupiah(cart.subtotal)),
        ...cart.diskonDipilih.map(
          (diskon) => _baris(
            diskon.nama,
            "-${formatRupiah(diskon.hitung(cart.subtotal))}",
            warna: Colors.green,
          ),
        ),
        _baris("Total Diskon", "-${formatRupiah(cart.totalDiskon)}"),
        _baris("PPN 5%", formatRupiah(cart.ppn)),
        const Divider(),
        _baris("Total", formatRupiah(cart.total), tebal: true),
      ],
    );
  }

  Widget _baris(
    String label,
    String nilai, {
    bool tebal = false,
    Color? warna,
  }) {
    final gaya = TextStyle(
      fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
      fontSize: tebal ? 16 : 14,
      color: warna,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: gaya)),
          Text(nilai, style: gaya),
        ],
      ),
    );
  }
}
