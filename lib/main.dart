import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Mobile Muamar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Halaman depan / Landing page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Colors.blue, Colors.indigo],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Foto Profil
            const CircleAvatar(
              radius: 65,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 65, color: Colors.indigo),
            ),
            const SizedBox(height: 15),
            const Text(
              'MUAMAR',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              '411212054',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 50),
            // Tombol Navigasi ke Detail
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DetailPage()),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Lihat Detail CV'),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman isi CV
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Curriculum Vitae')),
      // Pake ListView biar aman gak overflow kalo datanya banyak
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Personal Info',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _itemInfo(Icons.email, 'Email', 'muamaramar173@gmail.com'),
          _itemInfo(Icons.phone, 'Telepon', '+62 812 1285 2251'),
          _itemInfo(Icons.home, 'Alamat', 'Jakarta, Indonesia'),

          const Divider(height: 40),

          const Text(
            'Pendidikan',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title         : Text('S1 Teknik Informatika'),
            subtitle      : Text('Universitas Dian Nusantara\n2021 Genap - Sekarang'),
          ),

          const Divider(height: 40),

          const Text(
            'Skill Tambahan',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // Layout pake Wrap biar otomatis turun ke bawah
          Wrap(
            spacing: 8,
            children: [
              _myChip('Flutter'),
              _myChip('Dart'),
              _myChip('Firebase'),
              _myChip('Git'),
              _myChip('UI Design'),
            ],
          ),
        ],
      ),
    );
  }

  // Widget custom buat baris info
  Widget _itemInfo(IconData icon, String label, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(isi, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ],
      ),
    );
  }

  // Widget custom buat tag skill
  Widget _myChip(String teks) {
    return Chip(
      label: Text(teks),
      backgroundColor: Colors.blue.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
