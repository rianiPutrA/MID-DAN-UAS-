import 'package:flutter/material.dart';
import 'package:project_mid/models/hewan.dart';
import 'package:project_mid/widgets/home_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Hewan> daftarHewan = [
      Hewan(
        nama: "Kucing",
        habitat: "Rumah / lingkungan manusia",
        deskripsi:
            "Kucing adalah hewan mamalia kecil yang jinak dan banyak dipelihara sebagai teman di rumah...",
        imagePath: "kucing2.jpg",
      ),
      Hewan(
        nama: "Pinguin",
        habitat: "Daerah dingin seperti Antartika",
        deskripsi:
            "Penguin adalah burung laut yang tidak bisa terbang namun sangat mahir berenang...",
        imagePath: "pinguin.jpg",
      ),
      Hewan(
        nama: "Cicak",
        habitat: "Dinding rumah & pepohonan",
        deskripsi:
            "Cicak adalah reptil kecil dengan tubuh ramping dan kaki lengket...",
        imagePath: "ngerti.jpg",
      ),
      Hewan(
        nama: "Monyet",
        habitat: "Hutan tropis & pepohonan",
        deskripsi:
            "Monyet adalah primata cerdas dan lincah yang hidup berkelompok...",
        imagePath: "monyet.jpg",
      ),
      Hewan(
        nama: "Beruang",
        habitat: "Hutan, pegunungan, padang rumput",
        deskripsi:
            "Beruang adalah mamalia besar bertubuh kekar dengan bulu tebal...",
        imagePath: "baer.jpg",
      ),
      Hewan(
        nama: "Bintang Laut",
        habitat: "Laut dangkal & terumbu karang",
        deskripsi:
            "Bintang laut adalah hewan laut dari kelompok Echinodermata...",
        imagePath: "petrik.jpg",
      ),
      Hewan(
        nama: "Anjing",
        habitat: "Rumah & lingkungan manusia",
        deskripsi: "Anjing adalah hewan mamalia yang sangat setia...",
        imagePath: "dog.jpg",
      ),
      Hewan(
        nama: "Ikan",
        habitat: "Sungai, laut, danau",
        deskripsi:
            "Ikan adalah hewan yang hidup di air dan bernapas melalui insang...",
        imagePath: "ikan.jpg",
      ),
      Hewan(
        nama: "Harimau",
        habitat: "Hutan tropis & sabana",
        deskripsi: "Harimau adalah predator puncak dengan tubuh besar...",
        imagePath: "hari.jpg",
      ),
      Hewan(
        nama: "Buaya",
        habitat: "Sungai & rawa air tawar",
        deskripsi: "Buaya adalah reptil besar dengan moncong panjang...",
        imagePath: "buaya.jpg",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Hewan"),
        backgroundColor: const Color.fromARGB(255, 37, 8, 199),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: daftarHewan.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom
            crossAxisSpacing: 8, // jarak horizontal antar card
            mainAxisSpacing: 8, // jarak vertikal antar card
            childAspectRatio: 0.75, // tinggi card disesuaikan
          ),
          itemBuilder: (context, index) {
            return HomeCard(hewan: daftarHewan[index]);
          },
        ),
      ),
    );
  }
}
