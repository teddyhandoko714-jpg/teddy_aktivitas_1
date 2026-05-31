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
            // =====================
            // FIKSI & NOVEL
            // =====================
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

            // =====================
            // TEKNOLOGI
            // =====================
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

            // =====================
            // SAINS
            // =====================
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

            // =====================
            // SEJARAH
            // =====================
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

            // =====================
            // AGAMA
            // =====================
            BukuCard(
              judul: "Fiqih Islam",
              penulis: "Yusuf Qardhawi",
              halaman: "350 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/agama.jpg",
            ),

            // =====================
            // BIOGRAFI
            // =====================
            BukuCard(
              judul: "Steve Jobs",
              penulis: "Walter Isaacson",
              halaman: "450 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/biografi.jpg",
            ),

            // =====================
            // EKONOMI
            // =====================
            BukuCard(
              judul: "Ekonomi Mikro",
              penulis: "N. Gregory Mankiw",
              halaman: "400 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/ekonomi.jpg",
            ),

            // =====================
            // KESEHATAN
            // =====================
            BukuCard(
              judul: "Gaya Hidup Sehat",
              penulis: "Dr. Zaidul Akbar",
              halaman: "280 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/kesehatan.jpg",
            ),

            // =====================
            // BAHASA
            // =====================
            BukuCard(
              judul: "English Grammar",
              penulis: "Betty Azar",
              halaman: "300 Hal",
              bahasa: "Inggris",
              gambar: "assets/images/bahasa.jpg",
            ),

            // =====================
            // KOMIK & MANGA
            // =====================
            BukuCard(
              judul: "Naruto Vol. 1",
              penulis: "Masashi Kishimoto",
              halaman: "190 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/komik.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
