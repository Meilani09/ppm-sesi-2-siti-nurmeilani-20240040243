# PPM Sesi 2 — Product & Profile

Project Flutter sesuai instruksi tugas PPM Sesi 2.

## Menjalankan
1. Buka folder project ini di VS Code atau Android Studio.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter devices` untuk melihat perangkat yang tersedia.
4. Jalankan `flutter run`.

## Personalisasi
Buka `lib/main.dart`, lalu ubah data contoh berikut pada `ProfileCard`:
- Nama mahasiswa
- NIM
- Program studi / kelas

Ubah juga judul AppBar menjadi nama dan NIM Anda.

## Fitur
- Kartu profil mahasiswa menggunakan `StatelessWidget`.
- Lima ikon bintang.
- Kartu produk menggunakan `StatefulWidget`.
- Favorite: ikon hati berubah dan jumlah like bertambah/berkurang.
- Kuantitas produk dengan batas minimal 1.
- Total harga dihitung berdasarkan jumlah produk.
- Tombol tambah ke keranjang menampilkan SnackBar.
- Banner promo memakai `Stack` dan `Positioned`.

## Screenshot
Tambahkan screenshot aplikasi yang sudah dijalankan ke folder `screenshots/`,
lalu tautkan gambarnya di bagian ini sebelum mengunggah project ke GitHub.

Contoh:
`![Tampilan aplikasi](screenshots/app.png)`

Catatan: file hasil generate lokal seperti `.dart_tool/`, `build/`, Android SDK,
emulator, dan cache tidak disertakan dalam ZIP.
