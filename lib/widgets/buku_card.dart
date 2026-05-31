import 'package:flutter/material.dart';

class BukuCard extends StatelessWidget {
  final String judul;
  final String penulis;
  final String halaman;
  final String bahasa;
  final String gambar;

  const BukuCard({
    super.key,

    required this.judul,
    required this.penulis,
    required this.halaman,
    required this.bahasa,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),

            blurRadius: 5,

            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // GAMBAR BUKU
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),

            child: Image.asset(
              gambar,

              height: 180,

              width: double.infinity,

              fit: BoxFit.cover,
            ),
          ),

          // ISI CARD
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // JUDUL
                  Text(
                    judul,

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // DETAIL BUKU
                  Text("Penulis : $penulis"),

                  const SizedBox(height: 5),

                  Text("Halaman : $halaman"),

                  const SizedBox(height: 5),

                  Text("Bahasa : $bahasa"),

                  const Spacer(),

                  // TOMBOL PINJAM
                  SizedBox(
                    width: double.infinity,

                    height: 45,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () {
                        // POPUP KONFIRMASI
                        showDialog(
                          context: context,

                          builder: (context) {
                            return AlertDialog(
                              title: const Text("Konfirmasi"),

                              content: Text(
                                "Yakin ingin meminjam buku $judul ?",
                              ),

                              actions: [
                                // BATAL
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },

                                  child: const Text("Batal"),
                                ),

                                // YAKIN
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);

                                    // POPUP BERHASIL
                                    showDialog(
                                      context: context,

                                      builder: (context) {
                                        return AlertDialog(
                                          title: const Text("Berhasil"),

                                          content: Text(
                                            "Buku $judul berhasil dipinjam",
                                          ),

                                          actions: [
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },

                                              child: const Text("OK"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },

                                  child: const Text("Yakin"),
                                ),
                              ],
                            );
                          },
                        );
                      },

                      child: const Text(
                        "Pinjam Buku",

                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
