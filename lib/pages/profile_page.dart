import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _openInstagram() async {
    final Uri url = Uri.parse("https://instagram.com/tedywu_");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak dapat membuka Instagram');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blueGrey,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/images/profile.jpeg"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Teddy Handoko",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            Card(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const ListTile(
                    leading: Icon(Icons.person_outline, color: Colors.blueGrey),
                    title: Text("Teddy Handoko"),
                  ),

                  const Divider(height: 1),

                  const ListTile(
                    leading: Icon(Icons.phone_outlined, color: Colors.blueGrey),
                    title: Text("089526738194"),
                  ),

                  const Divider(height: 1),

                  const ListTile(
                    leading: Icon(Icons.email_outlined, color: Colors.blueGrey),
                    title: Text("teddyhandoko714@gmail.com"),
                  ),

                  const Divider(height: 1),

                  const ListTile(
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: Colors.blueGrey,
                    ),
                    title: Text("Surabaya"),
                  ),

                  const Divider(height: 1),

                  ListTile(
                    leading: const Icon(
                      Icons.alternate_email,
                      color: Colors.blueGrey,
                    ),

                    title: const Text(
                      "tedywu_",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),

                    trailing: const Icon(
                      Icons.open_in_new,
                      color: Colors.blueGrey,
                    ),

                    onTap: _openInstagram,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 5),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book, color: Colors.blueGrey),
                  SizedBox(width: 10),
                  Text(
                    "Ruang Baca Digital",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
