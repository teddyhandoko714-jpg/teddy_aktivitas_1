import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class SejarahPage extends StatelessWidget {
  const SejarahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sejarah Dunia"),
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
