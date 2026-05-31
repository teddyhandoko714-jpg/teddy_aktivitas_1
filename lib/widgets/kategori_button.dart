import 'package:flutter/material.dart';

class KategoriButton extends StatelessWidget {
  final String title;
  final Widget page;

  const KategoriButton({super.key, required this.title, required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: SizedBox(
        width: double.infinity,

        height: 55,

        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),

          onPressed: () {
            Navigator.push(
              context,

              MaterialPageRoute(builder: (context) => page),
            );
          },

          child: Text(
            title,

            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
