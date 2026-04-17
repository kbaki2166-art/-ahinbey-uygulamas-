import 'package:flutter/material.dart';
import 'detay.dart';

class Tesis {
  final String ad;
  final String aciklama;
  final String gorsel;

  Tesis({required this.ad, required this.aciklama, required this.gorsel});
}

class ListeSayfa extends StatefulWidget {
  const ListeSayfa({super.key});

  @override
  State<ListeSayfa> createState() => _ListeSayfaState();
}

class _ListeSayfaState extends State<ListeSayfa> {
  final List<Tesis> tumTesisler = [
    Tesis(
      ad: "yeşil vadi parkı ",
      aciklama: "türkiyenin en uzun parkı",
      gorsel: "assets/images/vadi.jpg",
    ),
    Tesis(
      ad: "Milli mücadele Müzesi",
      aciklama: "gaziantebimizin milli mücadalesini gösteren , anlatan müzemiz",
      gorsel: "assets/images/muze.jpg",
    ),
    Tesis(
      ad: "Kongre Merkezi",
      aciklama:
          "fuarlar, etkinlikler , nikah merasimi ,tiyatro vs gibi şeyler içerisinde düzenlenir ",
      gorsel: "assets/images/kongre.jpg",
    ),
    Tesis(
      ad: "Millet Cami",
      aciklama: "türkiyenin 2. en büyük camisi olan millet cami ",
      gorsel: "assets/images/cami.jpg",
    ),
  ];

  List<Tesis> gosterilenTesisler = [];

  @override
  void initState() {
    super.initState();
    gosterilenTesisler = tumTesisler;
  }

  void filtrele(String arama) {
    setState(() {
      gosterilenTesisler = tumTesisler
          .where((t) => t.ad.toLowerCase().contains(arama.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tesis Listesi")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Ara...",
                border: OutlineInputBorder(),
              ),
              onChanged: filtrele,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: gosterilenTesisler.length,
              itemBuilder: (context, index) {
                final tesis = gosterilenTesisler[index];

                return Card(
                  child: ListTile(
                    leading: Image.asset(
                      tesis.gorsel,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(tesis.ad),
                    subtitle: Text(kisalt(tesis.aciklama)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetaySayfa(tesis: tesis),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String kisalt(String text) {
    if (text.length > 30) {
      return "${text.substring(0, 30)}...";
    }
    return text;
  }
}
