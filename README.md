# Project UAS PBO - Sistem Reservasi Hotel (Dart CLI) + Multi-Agent System

## Identitas
- **Nama**: __NAMA_LENGKAP__
- **NIM**: __NIM__
- **Mata Kuliah**: Pemrograman Berorientasi Objek (Dart)
- **Semester**: 3

## Tema Aplikasi
Sistem Reservasi Hotel berbasis terminal (CLI) yang diorkestrasi oleh
beberapa **agen** (Multi-Agent System) untuk mendemonstrasikan bahwa
konsep OOP dapat dipakai membangun sistem yang menyerupai perilaku agen.

## Konsep OOP yang Diterapkan
1. **Class & Object** — `KamarHotel`, `KamarReguler`, `KamarSuite`, `Booking`, `Manager`, `AgenHotel` (+3 agen).
2. **Encapsulation** — field private (`_kodeKamar`, `_tarifMalam`) dengan getter/setter + validasi.
3. **Inheritance** — `KamarReguler`/`KamarSuite` menurunkan `KamarHotel`; `AgenPenerimaBooking`/`AgenConcierge`/`AgenAuditor` menurunkan `AgenHotel` (abstract).
4. **Polymorphism** — `cetakDetail()` (kamar) & `jalankan()` (agen) di-override, disimpan di `List<KamarHotel>` dan `List<AgenHotel>`, dipanggil polimorfik.
5. **Collection** — `List<KamarHotel>`, `List<Booking>`, `List<AgenHotel>`.
6. **Higher Order Function** — `.where()`, `.fold()`, `.any()`, `.reduce()`, `.firstWhere()`.
7. **Exception Handling** — `TarifTidakValidException`, `KamarTidakDitemukanException`, `DataAnomaliException` + `try-catch`.
8. **Async/Await** — `Future<void> simpanData()` dengan `await Future.delayed`.

## Arsitektur Multi-Agent (Showcase)
| Agen | Peran |
|------|-------|
| `AgenPenerimaBooking` | Menerima & memvalidasi permintaan booking |
| `AgenConcierge` | Merekomendasikan kamar termurah sesuai budget |
| `AgenAuditor` | Mengaudit data, melempar exception bila ada tarif anomali |

Manager mendaftarkan agen ke `List<AgenHotel>` lalu menjalankannya lewat
`jalankanSemuaAgen()` — pola orkestrasi agen yang umum di sistem AI agent.

## Fitur Program (Menu)
1. Tambah Data (Kamar Reguler / Suite)
2. Lihat Semua Data
3. Cari Data (keyword kode kamar)
4. Hitung Total (total tarif semua kamar)
5. Simpan Data (simulasi async)
6. Keluar
7. Mode Agen (AI) - Orkestrasi
8. Lihat Booking (bonus)

## Struktur Folder
```
project_uas/
├── bin/main.dart
├── lib/
│   ├── models/
│   │   ├── kamar_hotel.dart
│   │   ├── kamar_reguler.dart
│   │   ├── kamar_suite.dart
│   │   └── booking.dart
│   ├── controllers/manager.dart
│   ├── agents/
│   │   ├── agen_hotel.dart
│   │   ├── agen_penerima_booking.dart
│   │   ├── agen_concierge.dart
│   │   └── agen_auditor.dart
│   └── exceptions/
│       ├── tarif_tidak_valid_exception.dart
│       ├── kamar_tidak_ditemukan_exception.dart
│       └── data_anomali_exception.dart
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Program
1. Pastikan Dart SDK terinstall (`dart --version`).
2. Buka terminal di folder `project_uas`.
3. Jalankan: `dart run bin/main.dart`
4. Ikuti petunjuk menu.
