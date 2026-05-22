import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../widgets/card_laporan.dart';
import 'form_laporan_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static List<Laporan> daftarLaporan = [
    Laporan(
      id: "001",
      gedung: 'Gedung B',
      lantai: 'Lantai 9',
      ruangan: 'Ruang 925',
      keluhan: ["AC Mati"],
      urgensi: "Tinggi",
      status: "Diproses",
      tanggal: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              "Pantau fasilitas kampusmu di sini",
              style: TextStyle(
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: daftarLaporan.isEmpty
                  ? const Center(child: Text("Belum ada laporan"))
                  : ListView.builder(
                      itemCount: daftarLaporan.length,
                      itemBuilder: (context, index) =>
                          CardLaporan(laporan: daftarLaporan[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormLaporanScreen()),
          );
          if (result != null) {
            setState(() {
              daftarLaporan.insert(0, result);
            });
          }
        },
        label: const Text(
          "Buat Laporan",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        icon: const Icon(Icons.add),
        backgroundColor: isDark ? Colors.purple.shade300 : Colors.blue.shade300,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
