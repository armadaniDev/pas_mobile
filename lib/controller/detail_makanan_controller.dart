import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;

  final jumlahController = TextEditingController();
  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var totalBayar = 0.0.obs;

  @override
  
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;

    if (arguments is MakananModel) {
      makanan = arguments;
    } else {
      makanan = MakananModel(
        namaMakanan: '',
        hargaMakanan: '0',
        deskripsiMakanan: '',
        gambarMakanan: '',
      );
    }
  }

  void hitungTransaksi() {
    int jumlah = int.tryParse(jumlahController.text.trim()) ?? 0;

    if (jumlah <= 0) {
      subtotal.value = 0.0;
      ppn.value = 0.0;
      totalBayar.value = 0.0;
      Get.snackbar("Peringatan", "Jumlah pembelian minimal 1");
      return;
    }

    String hargaBersih = makanan.hargaMakanan.replaceAll('.', '');
    double hargaSatuan = double.tryParse(hargaBersih) ?? 0.0;

    subtotal.value = hargaSatuan * jumlah;
    ppn.value = subtotal.value * 0.05;
    totalBayar.value = subtotal.value + ppn.value;
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}
