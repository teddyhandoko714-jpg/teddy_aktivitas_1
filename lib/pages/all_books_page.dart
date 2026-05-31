import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class AllBooksPage extends StatelessWidget {
  const AllBooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Semua Buku"),
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: GridView.count(
          crossAxisCount: MediaQuery.of(context).size.width < 700 ? 1 : 2,

          crossAxisSpacing: 15,
          mainAxisSpacing: 15,

          childAspectRatio: MediaQuery.of(context).size.width < 700
              ? 0.82
              : 0.72,

          children: const [
            // Novel
            BukuCard(
              judul: "Hujan",
              penulis: "Tere Liye",
              halaman: "320 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/hujan.jpg",
            ),

            BukuCard(
              judul: "Laskar Pelangi",
              penulis: "Andrea Hirata",
              halaman: "280 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/laskar.jpg",
            ),

            // Teknologi
            BukuCard(
              judul: "Flutter Dasar",
              penulis: "Eko Kurniawan",
              halaman: "250 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/teknologi.jpg",
            ),

            BukuCard(
              judul: "Belajar AI",
              penulis: "Andrew Ng",
              halaman: "350 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/ai.jpg",
            ),

            // Sains
            BukuCard(
              judul: "Fisika Modern",
              penulis: "Albert Einstein",
              halaman: "300 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/fisika.jpg",
            ),

            BukuCard(
              judul: "Kimia Dasar",
              penulis: "Chang",
              halaman: "280 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/kimia.jpg",
            ),

            // Sejarah
            BukuCard(
              judul: "Perang Dunia 2",
              penulis: "Winston Churchill",
              halaman: "500 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/sejarah.jpg",
            ),

            BukuCard(
              judul: "Sejarah Romawi",
              penulis: "Mary Beard",
              halaman: "420 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/romawi.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
