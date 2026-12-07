import 'package:get/get.dart';
import 'package:pas_mobile/models/cart_item_model.dart';
import 'package:pas_mobile/models/diskon_model.dart';
import 'package:pas_mobile/models/makanan_model.dart';

class CartController extends GetxController {
  final items = <CartItemModel>[].obs;
  final diskonDipilih = <DiskonModel>[].obs;

  final daftarDiskon = <DiskonModel>[
    const DiskonModel(
      nama: 'Diskon 10%',
      keterangan: 'Potongan 10% dari subtotal',
      tipe: TipeDiskon.persen,
      nilai: 10,
    ),
    const DiskonModel(
      nama: 'Voucher Rp 5.000',
      keterangan: 'Potongan langsung Rp 5.000',
      tipe: TipeDiskon.nominal,
      nilai: 5000,
    ),
    const DiskonModel(
      nama: 'Diskon Belanja Rp 50.000',
      keterangan: 'Potongan Rp 10.000, minimal belanja Rp 50.000',
      tipe: TipeDiskon.nominal,
      nilai: 10000,
      minimalBelanja: 50000,
    ),
  ];

  int get jumlahItem => items.fold(0, (total, item) => total + item.qty);

  int get subtotal => items.fold(0, (total, item) => total + item.subtotal);

  int get totalDiskon {
    final total = diskonDipilih.fold(
      0,
      (total, diskon) => total + diskon.hitung(subtotal),
    );
    return total > subtotal ? subtotal : total;
  }

  int get dasarPpn => subtotal - totalDiskon;

  int get ppn => (dasarPpn * 0.05).round();

  int get total => dasarPpn + ppn;

  void tambah(MakananModel makanan, {int qty = 1}) {
    if (qty <= 0) qty = 1;

    final index = items.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );

    if (index >= 0) {
      items[index].qty += qty;
      items.refresh();
      return;
    }

    items.add(CartItemModel.fromMakanan(makanan)..qty = qty);
  }

  void tambahQty(CartItemModel item) {
    item.qty++;
    items.refresh();
  }

  void kurangQty(CartItemModel item) {
    item.qty--;

    if (item.qty <= 0) {
      items.remove(item);
    } else {
      items.refresh();
    }

    buangDiskonTidakBerlaku();
  }

  void hapus(CartItemModel item) {
    items.remove(item);
    buangDiskonTidakBerlaku();
  }

  void toggleDiskon(DiskonModel diskon) {
    if (diskonDipilih.contains(diskon)) {
      diskonDipilih.remove(diskon);
      return;
    }

    diskonDipilih.add(diskon);
  }

  void buangDiskonTidakBerlaku() {
    diskonDipilih.removeWhere((diskon) => !diskon.berlaku(subtotal));
  }

  void checkout() {
    if (items.isEmpty) return;

    final totalBayar = formatRupiah(total);
    items.clear();
    diskonDipilih.clear();
    Get.back();
    Get.snackbar('Checkout berhasil', 'Total bayar $totalBayar');
  }
}

String formatRupiah(int nilai) {
  final teks = nilai.toString();
  final buffer = StringBuffer();

  for (var i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(teks[i]);
  }

  return 'Rp $buffer';
}
