import '../models/kamar_hotel.dart';
import '../models/booking.dart';
import '../agents/agen_hotel.dart';

class Manager {
  final List<KamarHotel> _daftarKamar = [];
  final List<Booking> _daftarBooking = [];
  final List<AgenHotel> _agen = [];

  List<KamarHotel> get kamar => _daftarKamar;
  List<Booking> get booking => _daftarBooking;

  void daftarkanAgen(AgenHotel agen) => _agen.add(agen);
  void tambah(KamarHotel kamar) => _daftarKamar.add(kamar);
  void tambahBooking(Booking b) => _daftarBooking.add(b);

  KamarHotel? cariKamar(String kode) {
    try {
      return _daftarKamar.firstWhere((k) => k.kodeKamar == kode);
    } on StateError {
      return null;
    }
  }

  void tampilkanSemua() {
    if (_daftarKamar.isEmpty) {
      print('Belum ada kamar terdaftar.');
      return;
    }
    print('--- Daftar Kamar (${_daftarKamar.length}) ---');
    for (var kamar in _daftarKamar) {
      kamar.cetakDetail();
    }
  }

  void tampilkanBooking() {
    if (_daftarBooking.isEmpty) {
      print('Belum ada booking tercatat.');
      return;
    }
    print('--- Daftar Booking (${_daftarBooking.length}) ---');
    for (var b in _daftarBooking) {
      b.notaPemesanan();
    }
  }

  void cari(String keyword) {
    final hasil = _daftarKamar.where((k) => k.kodeKamar.toLowerCase().contains(keyword.toLowerCase()));
    if (hasil.isEmpty) {
      print('Kamar dengan keyword "$keyword" tidak ditemukan.');
      return;
    }
    print('--- Hasil Pencarian: "$keyword" ---');
    for (var kamar in hasil) {
      kamar.cetakDetail();
    }
  }

  double hitungTotal() {
    return _daftarKamar.fold(0.0, (total, kamar) => total + kamar.tarifMalam);
  }

  bool adaTarifDiatas(double batas) {
    return _daftarKamar.any((k) => k.tarifMalam > batas);
  }

  Future<void> simpanData() async {
    print('Menyimpan data reservasi...');
    await Future.delayed(const Duration(seconds: 2));
    print('Data berhasil disimpan (${_daftarKamar.length} kamar, ${_daftarBooking.length} booking).');
  }

  void jalankanSemuaAgen() {
    if (_agen.isEmpty) {
      print('Belum ada agen yang didaftarkan.');
      return;
    }
    print('>> ORKESTRASI MULTI-AGEN <<');
    for (var agen in _agen) {
      print('--- ${agen.namaPeran} ---');
      agen.jalankan(this);
      print('');
    }
  }
}
