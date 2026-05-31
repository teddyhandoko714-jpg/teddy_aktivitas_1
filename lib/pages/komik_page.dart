import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class KomikPage extends StatelessWidget {
  const KomikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Komik & Manga"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount:
              MediaQuery.of(context).size.width < 700 ? 1 : 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio:
              MediaQuery.of(context).size.width < 700
                  ? 0.82
                  : 0.72,
          children: const [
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