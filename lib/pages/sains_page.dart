import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class SainsPage extends StatelessWidget {
  const SainsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sains & Matematika"),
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
          ],
        ),
      ),
    );
  }
}
