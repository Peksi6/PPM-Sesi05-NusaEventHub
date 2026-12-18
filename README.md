# NusaEvent Hub

## Identitas Mahasiswa

| Keterangan | Informasi |
|---|---|
| Nama | Dimas Budi Santoso |
| NIM | 20240040002 |
| Program Studi | Teknik Informatika |
| Universitas | Universitas Nusa Putra |
| Mata Kuliah | Pemrograman Perangkat Mobile |
| Tugas | PPM Sesi 05 |

## Deskripsi Aplikasi

NusaEvent Hub merupakan aplikasi mobile berbasis Flutter
untuk menampilkan informasi seminar dan workshop,
melakukan pendaftaran peserta, menampilkan galeri poster
dan denah venue, serta mengelola tiket kegiatan.

## Fitur Aplikasi

- Daftar seminar dan workshop.
- Filter kategori AI, Mobile, IoT, dan Cybersecurity.
- Galeri poster menggunakan GridView.builder.
- Zoom dan pan menggunakan InteractiveViewer.
- Formulir pendaftaran dengan validasi input.
- Pemilihan tanggal menggunakan DatePicker.
- Pemilihan jenis peserta dan seminar kit.
- Donasi menggunakan Slider.
- Persetujuan peraturan menggunakan Checkbox.
- Loading indicator dan SnackBar.
- Pengelolaan tiket terdaftar.
- Pembatalan tiket menggunakan Dismissible dan AlertDialog.
- Badge jumlah tiket.
- Dark Mode dan Light Mode.
- Material Design 3.

## Struktur Project

```text
lib/
|-- main.dart
|-- models/
|   |-- event_item.dart
|   |-- registration_ticket.dart
|-- data/
|   |-- sample_events.dart
|-- screens/
|   |-- home_events_screen.dart
|   |-- event_registration_screen.dart
|   |-- registered_tickets_screen.dart
|-- widgets/
    |-- event_card.dart
    |-- filter_bottom_sheet.dart
    |-- venue_map_viewer.dart

test/
|-- widget_test.dart

screenshots/
|-- 01_halaman_utama_dark.png
|-- 02_halaman_utama_light.png
|-- 03_filter_kategori.png
|-- 04_hasil_filter.png
|-- 05_galeri_poster.png
|-- 06_zoom_poster.png
|-- 07_denah_venue.png
|-- 08_form_pendaftaran.png
|-- 09_validasi_form.png
|-- 10_form_terisi.png
|-- 11_loading.png
|-- 12_snackbar.png
|-- 13_tiket_terdaftar.png
|-- 14_dialog_pembatalan.png
|-- 15_tiket_dibatalkan.png
|-- 16_flutter_inspector.png
```

## Teknologi

- Flutter
- Dart
- Material Design 3
- Android Emulator
- Visual Studio Code
- Flutter DevTools

## Cara Menjalankan Aplikasi

```bash
flutter pub get
flutter run
```

## Pengujian Aplikasi

```bash
flutter analyze
flutter test
```

Hasil pengujian:

- Flutter Analyze: No issues found!
- Flutter Test: 5 tests passed.

## Screenshot Aplikasi

### Halaman Utama

| Dark Mode | Light Mode |
|---|---|
| ![Dark](screenshots/01_halaman_utama_dark.png) | ![Light](screenshots/02_halaman_utama_light.png) |

### Filter Kategori

| Filter | Hasil Filter |
|---|---|
| ![Filter](screenshots/03_filter_kategori.png) | ![Hasil](screenshots/04_hasil_filter.png) |

### Galeri dan Denah

| Galeri | Zoom Poster | Denah Venue |
|---|---|---|
| ![Galeri](screenshots/05_galeri_poster.png) | ![Zoom](screenshots/06_zoom_poster.png) | ![Denah](screenshots/07_denah_venue.png) |

### Formulir Pendaftaran

| Formulir | Validasi | Formulir Terisi |
|---|---|---|
| ![Form](screenshots/08_form_pendaftaran.png) | ![Validasi](screenshots/09_validasi_form.png) | ![Terisi](screenshots/10_form_terisi.png) |

### Proses Pendaftaran

| Loading | SnackBar |
|---|---|
| ![Loading](screenshots/11_loading.png) | ![SnackBar](screenshots/12_snackbar.png) |

### Pengelolaan Tiket

| Tiket Aktif | Dialog Pembatalan | Hasil Pembatalan |
|---|---|---|
| ![Tiket](screenshots/13_tiket_terdaftar.png) | ![Dialog](screenshots/14_dialog_pembatalan.png) | ![Batal](screenshots/15_tiket_dibatalkan.png) |

### Flutter Inspector

![Flutter Inspector](screenshots/16_flutter_inspector.png)

## Keterbatasan Aplikasi

Aplikasi menggunakan data seminar simulasi dan penyimpanan
tiket sementara dalam memori, tanpa database atau API.

## Kesimpulan

NusaEvent Hub menerapkan berbagai widget Flutter untuk
membangun antarmuka interaktif, navigasi, validasi formulir,
pengelolaan tiket, serta tampilan Material Design 3.

## Developer

Dimas Budi Santoso - 20240040002
Universitas Nusa Putra
