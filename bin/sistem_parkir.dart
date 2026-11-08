import 'package:pm_tugas_04_4243250001/models.dart';
import 'package:pm_tugas_04_4243250001/parkiran.dart';

void main() async {
  print('=== SIMULASI SISTEM PARKIR KAMPUS ===\n');

  final parkiranKampus = Parkiran(kapasitas: 2);

  parkiranKampus.logStream.listen((event) {
    print(event);
  });

  DateTime sekarang = DateTime.now();

  List<Kendaraan> antreanKendaraan = [
    Motor('BK 1234 AB', sekarang),
    MobilMember('B 9999 VIP', sekarang),
    Truk('D 8888 CC', sekarang),
  ];

  for (var kendaraan in antreanKendaraan) {
    try {
      print('\nSisa Slot: ${parkiranKampus.sisa}');
      await parkiranKampus.masuk(kendaraan);
    } catch (e) {
      print('Gagal Masuk: $e');
    }
  }

  DateTime waktuKeluar = sekarang.add(Duration(hours: 2, minutes: 15));

  print('\n--- Proses Kendaraan Keluar ---');
  await parkiranKampus.keluar('BK 1234 AB', waktuKeluar);
  await parkiranKampus.keluar('B 9999 VIP', waktuKeluar);

  print('\n====================================');
  print('TOTAL PENDAPATAN PARKIR: Rp ${parkiranKampus.pendapatan.toStringAsFixed(0)}');
  print('====================================');

  parkiranKampus.tutup();
}