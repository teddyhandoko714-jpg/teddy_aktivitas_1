import 'package:flutter/material.dart';
import '../widgets/buku_card.dart';

class AgamaPage extends StatelessWidget {
  const AgamaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agama"),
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
              judul: "Fiqih Islam",
              penulis: "Yusuf Qardhawi",
              halaman: "350 Hal",
              bahasa: "Indonesia",
              gambar: "assets/images/agama.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
