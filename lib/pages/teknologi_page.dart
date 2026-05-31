import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class TeknologiPage extends StatelessWidget {
  const TeknologiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teknologi & IT"),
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
          ],
        ),
      ),
    );
  }
}
