class Laporan {
  final String id;
  final String gedung;
  final String lantai;
  final String ruangan;
  final List<String> keluhan;
  final String urgensi;
  final String status;
  final DateTime tanggal;

  Laporan({
    required this.id,
    required this.gedung,
    required this.lantai,
    required this.ruangan,
    required this.keluhan,
    required this.urgensi,
    required this.status,
    required this.tanggal,
  });
}
