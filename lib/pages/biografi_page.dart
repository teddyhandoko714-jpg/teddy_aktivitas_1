import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class BiografiPage extends StatelessWidget {
  const BiografiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Biografi"),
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
              judul: "Steve Jobs",
              penulis: "Walter Isaacson",
              halaman: "450 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/biografi.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
