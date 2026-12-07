import 'package:flutter/material.dart';
import 'package:pas_mobile/models/makanan_model.dart';

// Warna utama aplikasi (tanpa file tema).
const warnaUtama = Color(0xFFFF6B2C);

class FoodCard extends StatelessWidget {
  final MakananModel makanan;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const FoodCard({
    super.key,
    required this.makanan,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar mengisi sisa tinggi card, jadi tidak ada ruang kosong.
            Expanded(
              child: SizedBox(width: double.infinity, child: _gambar()),
            ),
            // Nama, harga, dan tombol keranjang menempel rapat di bawah gambar.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    makanan.namaMakanan,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          "Rp ${makanan.hargaMakanan}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: warnaUtama,
                          ),
                        ),
                      ),
                      _TombolTambah(onPressed: onAdd),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gambar() {
    if (makanan.gambarMakanan.isEmpty) {
      return _placeholder();
    }

    return Image.network(
      makanan.gambarMakanan,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(Icons.fastfood, size: 36, color: Colors.grey),
    );
  }
}

class _TombolTambah extends StatelessWidget {
  final VoidCallback onPressed;

  const _TombolTambah({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: warnaUtama,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: const Padding(
          padding: EdgeInsets.all(9),
          child: Icon(Icons.add_shopping_cart, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}
