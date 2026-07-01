# UAS Pemrograman - InventarisKu

Tema aplikasi: Inventaris barang.

Aplikasi ini dibuat untuk mengelola data inventaris barang secara digital menggunakan Flutter.

## Fitur Utama

- Login
- Registrasi
- Dashboard
- List data barang dengan ListView.builder
- Search data barang berdasarkan kode, nama, kategori, atau keterangan
- Tambah data barang
- Detail data barang
- Edit data barang
- Hapus data dengan dialog konfirmasi
- Validasi form
- Navigasi antarhalaman
- Logout

## Fitur Tambahan

- Shared Preferences untuk menyimpan akun, status login, dan data barang
- Data barang berbeda untuk setiap akun
- Loading indicator
- Dialog sukses/gagal
- UI modern menggunakan card, icon, gradient, padding, dan spacing
- Gambar barang dari link URL

## Contoh Link Gambar

Gunakan contoh link seperti ini pada field `Link Gambar Barang`:

- https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=800
- https://images.unsplash.com/photo-1612815154858-60aa4c59eaa6?w=800
- https://images.unsplash.com/photo-1580480055273-228ff5388ef8?w=800

## Cara Menjalankan

1. Extract ZIP ini.
2. Buka folder project hasil extract.
3. Jalankan:

```powershell
$env:Path += ";C:\flutter\bin"
flutter pub get
flutter run -d chrome
```

Untuk menjalankan ke HP Android:

```powershell
flutter devices
flutter run
```

Pastikan HP sudah mengaktifkan Developer Options dan USB Debugging.

## Catatan

Tidak ada tampilan akun demo di halaman login. Untuk masuk aplikasi, buat akun terlebih dahulu melalui halaman registrasi.
