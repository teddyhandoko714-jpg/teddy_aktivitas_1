import 'package:flutter/material.dart';

import '../widgets/kategori_button.dart';

import 'novel_page.dart';
import 'teknologi_page.dart';
import 'sains_page.dart';
import 'sejarah_page.dart';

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
            ],
          ),
        ),
      ),
    );
  }
}
