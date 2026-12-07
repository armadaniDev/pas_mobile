enum TipeDiskon { persen, nominal }

class DiskonModel {
  final String nama;
  final String keterangan;
  final TipeDiskon tipe;
  final double nilai;
  final int minimalBelanja;

  const DiskonModel({
    required this.nama,
    required this.keterangan,
    required this.tipe,
    required this.nilai,
    this.minimalBelanja = 0,
  });

  bool berlaku(int subtotal) => subtotal > 0 && subtotal >= minimalBelanja;

  int hitung(int subtotal) {
    if (!berlaku(subtotal)) return 0;
    final potongan = tipe == TipeDiskon.persen
        ? subtotal * nilai / 100
        : nilai;
    return potongan.round().clamp(0, subtotal).toInt();
  }
}
