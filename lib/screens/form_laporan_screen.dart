import 'package:flutter/material.dart';
import '../models/laporan.dart';

class FormLaporanScreen extends StatefulWidget {
  const FormLaporanScreen({super.key});

  @override
  State<FormLaporanScreen> createState() => _FormLaporanScreenState();
}

class _FormLaporanScreenState extends State<FormLaporanScreen> {
  final TextEditingController _ruanganController = TextEditingController();

  String? _gedung;
  String? _lantai;
  final List<String> _keluhan = [];
  String _urgensi = "Sedang";

  final List<String> _listGedung = ["Gedung A", "Gedung B", "Gedung C"];
  final List<String> _listLantai = List.generate(12, (i) => (i + 1).toString());
  final List<String> _opsiMasalah = [
    "AC Mati",
    "Keran Air Bermasalah",
    "Lampu Putus",
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Form Laporan"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Detail Lokasi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Gedung",
                      filled: true,
                      fillColor: isDarkMode ? Colors.grey[900] : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    initialValue: _gedung,
                    items: _listGedung
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => _gedung = v),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Lantai",
                      filled: true,
                      fillColor: isDarkMode ? Colors.grey[900] : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    initialValue: _lantai,
                    items: _listLantai
                        .map(
                          (e) =>
                              DropdownMenuItem(value: e, child: Text("Lt. $e")),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _lantai = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _ruanganController,
              decoration: InputDecoration(
                labelText: "Nama Ruangan (Misal: Lab 102 / Kantin)",
                hintText: "Masukkan detail ruangan...",
                filled: true,
                fillColor: isDarkMode ? Colors.grey[900] : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 32),
            const Text(
              "Masalah Fasilitas",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ..._opsiMasalah.map(
              (m) => CheckboxListTile(
                title: Text(m),
                value: _keluhan.contains(m),
                activeColor: Colors.purple,
                onChanged: (v) =>
                    setState(() => v! ? _keluhan.add(m) : _keluhan.remove(m)),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),

            const SizedBox(height: 32),
            const Text(
              "Tingkat Urgensi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Center(
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'Rendah', label: Text('Rendah')),
                  ButtonSegment(value: 'Sedang', label: Text('Sedang')),
                  ButtonSegment(value: 'Tinggi', label: Text('Tinggi')),
                ],
                selected: {_urgensi},
                onSelectionChanged: (val) =>
                    setState(() => _urgensi = val.first),
              ),
            ),

            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  // ignore: deprecated_member_use
                  disabledBackgroundColor: Colors.purple.withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed:
                    (_gedung == null ||
                        _lantai == null ||
                        _keluhan.isEmpty ||
                        _ruanganController.text.isEmpty)
                    ? null
                    : _submitLaporan,
                child: const Text(
                  "Kirim Laporan",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submitLaporan() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Kirim Laporan?"),
        content: const Text(
          "Laporan kamu akan segera diproses oleh pihak kampus.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.purple),
            onPressed: () {
              final result = Laporan(
                id: "LAP-${DateTime.now().millisecondsSinceEpoch}",
                gedung: _gedung!,
                lantai: _lantai!,
                ruangan: _ruanganController.text,
                keluhan: _keluhan,
                urgensi: _urgensi,
                status: "Menunggu",
                tanggal: DateTime.now(),
              );
              Navigator.pop(ctx);
              Navigator.pop(context, result);
            },
            child: const Text("Ya, Kirim"),
          ),
        ],
      ),
    );
  }
}
