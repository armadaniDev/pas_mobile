import 'package:pas_mobile/models/makanan_model.dart';

class CartItemModel {
  final MakananModel makanan;
  final int hargaSatuan;
  int qty;

  CartItemModel({
    required this.makanan,
    required this.hargaSatuan,
    this.qty = 1,
  });

  factory CartItemModel.fromMakanan(MakananModel makanan) {
    return CartItemModel(
      makanan: makanan,
      hargaSatuan: int.tryParse(makanan.hargaMakanan.replaceAll('.', '')) ?? 0,
    );
  }

  int get subtotal => hargaSatuan * qty;
}
