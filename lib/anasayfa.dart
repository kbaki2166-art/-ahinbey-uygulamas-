import 'package:flutter/material.dart';
import 'liste.dart';

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Şahinbey Belediyesi"),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Image.asset("assets/images/logo.png", height: 30),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/images/logo.png", height: 120)),
          const SizedBox(height: 20),
          const Text("Tesis Uygulaması", style: TextStyle(fontSize: 20)),
          const SizedBox(height: 30),
          ElevatedButton(
            child: const Text("Tesisleri Gör"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ListeSayfa()),
              );
            },
          ),
        ],
      ),
    );
  }
}
