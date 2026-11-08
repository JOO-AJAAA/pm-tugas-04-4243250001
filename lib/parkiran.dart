import 'dart:async';
import 'models.dart';

// 3. Custom Exception untuk kondisi parkir penuh
class ParkirPenuh implements Exception {
  final String pesan;
  ParkirPenuh([this.pesan = 'Maaf, kapasitas parkir sudah penuh!']);

  @override
  String toString() => 'ParkirPenuhException: $pesan';
}

class Parkiran {
  final int kapasitas;
  
  final List<Kendaraan> _daftarKendaraan = [];
  double _totalPendapatan = 0.0;

  final StreamController<String> _eventController = StreamController<String>.broadcast();

  Parkiran({required this.kapasitas});

  int get sisa => kapasitas - _daftarKendaraan.length;
  double get pendapatan => _totalPendapatan;
  Stream<String> get logStream => _eventController.stream;

  Future<void> masuk(Kendaraan kendaraan) async {
    if (sisa <= 0) {
      throw ParkirPenuh();
    }
    
    print('... Membuka palang pintu untuk ${kendaraan.plat} ...');
    await Future.delayed(Duration(seconds: 1)); 
    
    _daftarKendaraan.add(kendaraan);
    _eventController.add('[EVENT] ${kendaraan.jenis} [${kendaraan.plat}] berhasil MASUK.');
  }

  // Method keluar async (Simulasi pembayaran dan palang pintu)
  Future<void> keluar(String plat, DateTime waktuKeluar) async {
    Kendaraan? kendaraan;
    for (var k in _daftarKendaraan) {
      if (k.plat == plat) {
        kendaraan = k;
        break;
      }
    }

    if (kendaraan == null) {
      print('Kendaraan dengan plat $plat tidak ditemukan di parkiran.');
      return;
    }

    print('... Memproses pembayaran untuk $plat ...');
    await Future.delayed(Duration(seconds: 1)); 
    
    double biayaParkir = kendaraan.biaya(waktuKeluar);
    _totalPendapatan += biayaParkir;
    _daftarKendaraan.remove(kendaraan);
    
    _eventController.add('[EVENT] ${kendaraan.jenis} [${kendaraan.plat}] KELUAR. Biaya: Rp ${biayaParkir.toStringAsFixed(0)}');
  }

  void tutup() {
    _eventController.close();
  }
}