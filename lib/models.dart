abstract class Kendaraan {
  final String plat;
  final DateTime waktuMasuk;

  // Constructor menggunakan positional parameters (tanpa kurung kurawal {})
  Kendaraan(this.plat, this.waktuMasuk);

  // Getter abstrak yang wajib diimplementasikan oleh subclass
  String get jenis;
  double get tarifPerJam;

  // Method untuk menghitung biaya dengan pembulatan ke atas, minimal 1 jam
  double biaya(DateTime keluar) {
    Duration selisih = keluar.difference(waktuMasuk);
    
    // Konversi ke jam dan lakukan pembulatan ke atas
    int durasiJam = (selisih.inMinutes / 60).ceil();
    
    // Minimal parkir dihitung 1 jam
    if (durasiJam < 1) {
      durasiJam = 1;
    }
    
    return durasiJam * tarifPerJam;
  }
}

// 2. Mixin untuk memberikan diskon 50% bagi yang Berlangganan
mixin Berlangganan on Kendaraan {
  @override
  double biaya(DateTime keluar) {
    // Memotong biaya asli sebanyak 50%
    return super.biaya(keluar) * 0.5;
  }
}

// Subclass 1: Motor
class Motor extends Kendaraan {
  Motor(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Motor';

  @override
  double get tarifPerJam => 2000.0;
}

// Subclass 2: Mobil
class Mobil extends Kendaraan {
  Mobil(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Mobil';

  @override
  double get tarifPerJam => 5000.0;
}

// Subclass 3: Truk
class Truk extends Kendaraan {
  Truk(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Truk';

  @override
  double get tarifPerJam => 10000.0;
}

// Subclass Tambahan: Mobil yang menggunakan Mixin Berlangganan
class MobilMember extends Mobil with Berlangganan {
  MobilMember(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Mobil (Member Berlangganan)';
}