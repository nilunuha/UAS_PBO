import 'dart:io';
import '../models/booking.dart';
import '../exceptions/kamar_tidak_ditemukan_exception.dart';
import 'agen_hotel.dart';
import '../controllers/manager.dart';

class AgenPenerimaBooking extends AgenHotel {
  @override
  String get namaPeran => 'Agen Penerima Booking';

  @override
  void jalankan(Manager manager) {
    stdout.write('Nama pelanggan : ');
    final nama = stdin.readLineSync() ?? '';
    stdout.write('Kode kamar     : ');
    final kode = stdin.readLineSync() ?? '';

    final kamar = manager.cariKamar(kode);
    if (kamar == null) {
      throw KamarTidakDitemukanException('Kode "$kode" tidak terdaftar');
    }

    manager.tambahBooking(Booking(nama, kamar));
    print('Booking atas nama "$nama" berhasil dicatat oleh agen.');
  }
}
