import 'package:flutter/material.dart';

import '../widgets/kategori_button.dart';

import 'novel_page.dart';
import 'teknologi_page.dart';
import 'sains_page.dart';
import 'sejarah_page.dart';

import 'agama_page.dart';
import 'biografi_page.dart';
import 'ekonomi_page.dart';
import 'kesehatan_page.dart';
import 'bahasa_page.dart';
import 'komik_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ruang Baca Digital"),
        backgroundColor: Colors.blueGrey,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              // Banner Perpustakaan
              Container(
                height: 180,
                width: double.infinity,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),

                  image: const DecorationImage(
                    image: AssetImage("assets/images/library.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Kategori Lama
              KategoriButton(title: "Fiksi & Novel", page: const NovelPage()),

              KategoriButton(
                title: "Teknologi & IT",
                page: const TeknologiPage(),
              ),

              KategoriButton(
                title: "Sains & Matematika",
                page: const SainsPage(),
              ),

              KategoriButton(title: "Sejarah Dunia", page: const SejarahPage()),

              // Kategori Baru
              KategoriButton(title: "Agama", page: const AgamaPage()),

              KategoriButton(title: "Biografi", page: const BiografiPage()),

              KategoriButton(
                title: "Ekonomi & Bisnis",
                page: const EkonomiPage(),
              ),

              KategoriButton(title: "Kesehatan", page: const KesehatanPage()),

              KategoriButton(title: "Bahasa", page: const BahasaPage()),

              KategoriButton(title: "Komik & Manga", page: const KomikPage()),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
