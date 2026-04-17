import 'package:flutter/material.dart';
import 'liste.dart';

class DetaySayfa extends StatelessWidget {
  final Tesis tesis;

  const DetaySayfa({super.key, required this.tesis});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tesis.ad)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(tesis.gorsel),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(tesis.aciklama, style: const TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
