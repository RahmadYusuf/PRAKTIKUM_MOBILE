import 'package:flutter/material.dart';

void main() {
  runApp(const MotoGPApp()); // jalankan app
}

class MotoGPApp extends StatelessWidget {
  const MotoGPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MotoGP Ticket",
      home: const InputNamaPage(), // halaman awal
    );
  }
}

//  PAGE 1: INPUT NAMA 
class InputNamaPage extends StatelessWidget {
  const InputNamaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pemesanan Tiket MotoGP"),
        backgroundColor: Colors.red, // warna merah
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // padding layar
        child: Column(
          children: [
            const Text("Masukkan Nama:"), // label
            const SizedBox(height: 8), // jarak
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey), // border input
              ),
              child: const TextField(
                decoration: InputDecoration(border: InputBorder.none), // input nama
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red), // tombol merah
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TiketPage()), // ke page 2
                );
              },
              child: const Text("Lanjut"), // teks tombol
            ),
          ],
        ),
      ),
    );
  }
}

//  PAGE 2: PILIH TIKET 
class TiketPage extends StatelessWidget {
  const TiketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Tiket"),
        backgroundColor: Colors.red, // merah
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 10), // jarak antar box
            decoration: BoxDecoration(color: Colors.blue[200]), // warna box
            child: const Row(children: [Text("Regular Grandstand  Rp140.000")]), // isi box
          ),
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: Colors.blue[200]),
            child: const Row(children: [Text("Premium Grandstand Rp315.000")]),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: Colors.blue[200]),
            child: const Row(children: [Text("VIP Luxury Tent Rp5.812.500")]),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: Colors.blue[200]),
            child: const Row(children: [Text("VIP Deluxe Class  Rp11.250.000")]),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: Colors.blue[200]),
            child: const Row(children: [Text("VIP Premiere  Rp15.000.000")]),
          ),

          const Spacer(), // dorong tombol ke bawah

          SizedBox(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red), // tombol merah
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KonfirmasiPage()), // ke page 3
                );
              },
              child: const Text("Bayar"), // teks tombol
            ),
          ),
        ],
      ),
    );
  }
}

//  PAGE 3: KONFIRMASI PEMESANAN TIKET 
class KonfirmasiPage extends StatelessWidget {
  const KonfirmasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Konfirmasi"), // judul
        backgroundColor: Colors.red, // merah
      ),
      body: const Center(
        child: Text(
          "Terima kasih sudah melakukan pemesanan", // teks konfirmasi
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
