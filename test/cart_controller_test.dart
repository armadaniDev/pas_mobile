import 'package:flutter_test/flutter_test.dart';
import 'package:pas_mobile/controller/cart_controller.dart';
import 'package:pas_mobile/models/makanan_model.dart';

MakananModel _makanan(String nama, String harga) => MakananModel(
  namaMakanan: nama,
  hargaMakanan: harga,
  gambarMakanan: '',
  deskripsiMakanan: '',
);

void main() {
  test('keranjang: qty, diskon, ppn, total', () {
    final cart = CartController();
    final nasiGoreng = _makanan('Nasi Goreng', '25.000');

    cart.tambah(nasiGoreng);
    cart.tambah(nasiGoreng, qty: 2);
    expect(cart.items.length, 1);
    expect(cart.jumlahItem, 3);
    expect(cart.subtotal, 75000);
    expect(cart.ppn, 3750);
    expect(cart.total, 78750);

    cart.toggleDiskon(cart.daftarDiskon[0]);
    expect(cart.totalDiskon, 7500);
    expect(cart.ppn, 3375);
    expect(cart.total, 70875);

    cart.toggleDiskon(cart.daftarDiskon[2]);
    expect(cart.totalDiskon, 17500);
    expect(cart.ppn, 2875);
    expect(cart.total, 60375);

    cart.kurangQty(cart.items.first);
    expect(cart.items.first.qty, 2);
    expect(cart.subtotal, 50000);

    cart.kurangQty(cart.items.first);
    cart.kurangQty(cart.items.first);
    expect(cart.items, isEmpty);
    expect(cart.total, 0);
    expect(cart.diskonDipilih, isEmpty);
  });

  test('format rupiah pakai titik ribuan', () {
    expect(formatRupiah(0), 'Rp 0');
    expect(formatRupiah(25000), 'Rp 25.000');
    expect(formatRupiah(1250000), 'Rp 1.250.000');
  });
}
