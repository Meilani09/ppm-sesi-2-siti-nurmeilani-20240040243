# PPM Sesi 2 - Dasar Flutter dan Widget

Aplikasi Flutter sederhana berisi halaman **Product & Profile** dengan tema alat tulis kantor dan palet warna earth tone.

## Identitas

| | |
|---|---|
| Nama | Siti Nurmeilani |
| NIM | 20240040243 |
| Prodi / Kelas | Teknik Informatika / TI24D |
| Mata Kuliah | Pemrograman Perangkat Mobile (PPM) - Sesi 2 |

## Deskripsi

Halaman utama menampilkan kartu profil mahasiswa, banner promo, dan kartu produk **Buku Tulis Kraft A5** (kategori Alat Tulis Kantor). Pengguna bisa menyukai produk, memilih warna sampul, mengatur jumlah, melihat total harga, dan menambahkan produk ke keranjang.

## Fitur

- **AppBar** berisi `PPM Sesi 2 - Nama (NIM)`.
- **Kartu profil** (`StatelessWidget`): nama, NIM, prodi/kelas, ikon profil, dan 5 ikon bintang.
- **Banner promo** menggunakan `Stack` dan `Positioned`.
- **Kartu produk** (`StatefulWidget`): placeholder gambar, nama, harga, dan kategori.
- **Tombol Favorite**: ikon hati berubah saat ditekan, jumlah Like bertambah atau berkurang.
- **Tombol - dan +** untuk jumlah produk, dengan jumlah minimal 1.
- **Total harga** berubah sesuai jumlah produk.
- **Tombol Tambah ke Keranjang** menampilkan `SnackBar`.
- **Fitur tambahan**: pilihan warna sampul (Cokelat Kraft, Hijau Zaitun, Terakota, Krem Pasir) dengan animasi perubahan warna.

## Widget yang Digunakan

`Scaffold`, `AppBar`, `ListView`, `Row`, `Column`, `Container`, `Card`, `Stack`, `Positioned`, `Icon`, `IconButton`, `FilledButton`, `ChoiceChip`, `SnackBar`, `AnimatedContainer`, `AnimatedSwitcher`, `StatelessWidget`, dan `StatefulWidget`.

## Palet Warna

| Warna | Kode |
|---|---|
| Terakota | `#B85C38` |
| Cokelat kakao | `#5C4033` |
| Cokelat tua | `#3E2B20` |
| Krem | `#F7F0E3` |
| Sand | `#E8D9BF` |
| Olive | `#7D8F5B` |
| Mustard | `#D9A441` |

## Cara Menjalankan

1. Pastikan Flutter SDK sudah terpasang (`flutter doctor`).
2. Clone repository ini:
   ```bash
   git clone <URL-REPOSITORY-KAMU>
   cd <NAMA-FOLDER-PROJECT>
   ```
3. Ambil dependensi:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi di emulator, HP, atau Chrome:
   ```bash
   flutter run
   ```

## Struktur Utama

```
lib/
  main.dart      # Seluruh kode aplikasi
pubspec.yaml     # Konfigurasi dan dependensi project
screenshots/     # Screenshot hasil aplikasi
```

## Screenshot

### 1. Tampilan awal
App bar, kartu profil, banner promo, dan kartu produk.
<img width="985" height="810" alt="Screenshot 2026-11-28 215746" src="https://github.com/user-attachments/assets/5c2238e6-1c37-401f-952f-cb1b8e541429" />


### 2. Kartu produk dan pilihan warna sampul
Gambar produk, nama, harga, kategori, Like, pilihan warna, jumlah, total harga, dan tombol keranjang.
<img width="977" height="812" alt="Screenshot 2026-11-28 220257" src="https://github.com/user-attachments/assets/413effea-505a-4cac-bc8d-420dbe78c2fd" />


### 3. Favorite dan SnackBar
Hati terisi, Like menjadi 1, varian Terakota dipilih, dan SnackBar muncul setelah menekan **Tambah ke Keranjang**.
<img width="985" height="817" alt="Screenshot 2026-11-28 220339" src="https://github.com/user-attachments/assets/7da3dcb2-917c-4b08-a517-f2eda006fcc6" />


### 4. Jumlah dan total harga
<img width="982" height="817" alt="Screenshot 2026-11-28 220402" src="https://github.com/user-attachments/assets/389020d2-0242-41ba-9f4e-ea1eccd66ddf" />

### 5. Jumlah minimal 1
<img width="981" height="813" alt="Screenshot 2026-11-28 220434" src="https://github.com/user-attachments/assets/248aec9a-7506-4540-a9a7-b9c32c290bd6" />
