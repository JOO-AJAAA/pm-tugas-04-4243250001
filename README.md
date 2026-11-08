# Sistem Parkir Kampus (Console)

Tugas ini merupakan implementasi simulasi sistem manajemen parkir berbasis command-line (Console) menggunakan bahasa pemrograman Dart. Program ini menerapkan prinsip Pemrograman Berorientasi Objek (OOP) dan Asynchronous Programming.

## A. Identitas
* **Nama:** [Isi Nama Lengkap Kamu]
* **NIM:** [Isi NIM Kamu]
* **Kelas:** [Isi Kelas Kamu, misal: IF-45-01]
* **Mata Kuliah:** Pemrograman Mobile (Pertemuan 4)

---

## B. Diagram Kelas Sederhana
![alt text](image.png)

---

## C. Tangkapan Layar Keluaran (Output)
![Screenshot Output](image-1.png)

---

## D. Penjelasan Penerapan Pilar OOP & Asynchronous
Program ini berhasil mengintegrasikan konsep OOP tingkat lanjut dan manajemen asinkronus dalam bahasa Dart dengan rincian sebagai berikut:

1. **Enkapsulasi (Encapsulation):** Diterapkan pada kelas `Parkiran` dengan menyembunyikan properti `_daftarKendaraan` dan `_totalPendapatan` menggunakan modifier privat (`_`). Data tersebut hanya dapat diakses secara aman dari luar kelas melalui getter publik `sisa` dan `pendapatan`.
2. **Pewarisan & Polimorfisme (Inheritance & Polymorphism):** Kelas abstrak `Kendaraan` bertindak sebagai superclass yang diwarisi oleh subclass `Motor`, `Mobil`, dan `Truk`. Polimorfisme ditunjukkan pada berkas `main.dart`, di mana sebuah `List<Kendaraan>` dapat menampung berbagai objek subclass yang berbeda secara dinamis saat melakukan perulangan masuk parkir.
3. **Mixin:** Menggunakan mixin `Berlangganan` yang diaplikasikan pada kelas `MobilMember`. Mixin ini berhasil melakukan override pada method `biaya()` untuk memotong tarif dasar sebesar 50% tanpa merusak struktur hierarki pewarisan utama.
4. **Asynchronous Programming:** Proses palang pintu masuk dan keluar disimulasikan secara asinkron menggunakan `Future.delayed` dengan kata kunci `async`/`await`. Selain itu, pencatatan log aktivitas memanfaatkan `StreamController.broadcast()` untuk mengirimkan event masuk-keluar secara langsung (*real-time*) kepada listener yang terdaftar.

---

## E. Pernyataan Penggunaan AI
Pengembangan kode program dan penyusunan dokumentasi proyek ini dibantu oleh asisten AI untuk memvalidasi struktur arsitektur folder, membantu melacak kesalahan penulisan (*debugging* baris import).
