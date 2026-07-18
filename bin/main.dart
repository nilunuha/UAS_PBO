import 'dart:io';
import '../lib/models/kamar_reguler.dart';
import '../lib/models/kamar_suite.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/tarif_tidak_valid_exception.dart';
import '../lib/exceptions/kamar_tidak_ditemukan_exception.dart';
import '../lib/exceptions/data_anomali_exception.dart';
import '../lib/agents/agen_penerima_booking.dart';
import '../lib/agents/agen_concierge.dart';
import '../lib/agents/agen_auditor.dart';

void main() async {
  final manager = Manager();

  manager.daftarkanAgen(AgenPenerimaBooking());
  manager.daftarkanAgen(AgenConcierge());
  manager.daftarkanAgen(AgenAuditor());

  print('=============================================');
  print('   SISTEM RESERVASI HOTEL (CLI) - UAS PBO');
  print('   + Multi-Agent System (AI)');
  print('=============================================');

  while (true) {
    print('\n===== MENU =====');
    print('1. Tambah Data');
    print('2. Lihat Semua Data');
    print('3. Cari Data');
    print('4. Hitung Total');
    print('5. Simpan Data');
    print('6. Keluar');
    print('7. Mode Agen (AI) - Orkestrasi');
    print('8. Lihat Booking (bonus)');
    stdout.write('Pilih menu (1-8): ');

    final pilihan = stdin.readLineSync();

    try {
      switch (pilihan) {
        case '1':
          await tambahKamar(manager);
          break;
        case '2':
          manager.tampilkanSemua();
          break;
        case '3':
          stdout.write('Masukkan keyword kode kamar: ');
          final keyword = stdin.readLineSync() ?? '';
          manager.cari(keyword);
          break;
        case '4':
          final total = manager.hitungTotal();
          print('Total tarif semua kamar: Rp$total');
          break;
        case '5':
          await manager.simpanData();
          break;
        case '6':
          print('Terima kasih! Sampai jumpa.');
          return;
        case '7':
          manager.jalankanSemuaAgen();
          break;
        case '8':
          manager.tampilkanBooking();
          break;
        default:
          print('Pilihan tidak valid. Masukkan angka 1-8.');
      }
    } on TarifTidakValidException catch (e) {
      print('Gagal: $e');
    } on KamarTidakDitemukanException catch (e) {
      print('Gagal: $e');
    } on DataAnomaliException catch (e) {
      print('Gagal: $e');
    } catch (e) {
      print('Terjadi kesalahan: $e');
    }
  }
}

Future<void> tambahKamar(Manager manager) async {
  stdout.write('Jenis (1=Reguler, 2=Suite): ');
  final jenis = stdin.readLineSync();

  stdout.write('Kode Kamar: ');
  final kode = stdin.readLineSync() ?? '';

  stdout.write('Tarif per Malam: ');
  final tarifStr = stdin.readLineSync() ?? '';
  final tarif = double.tryParse(tarifStr);
  if (tarif == null) {
    throw TarifTidakValidException('Tarif harus berupa angka');
  }

  if (jenis == '1') {
    stdout.write('Ekstra Bed? (y/n): ');
    final bed = (stdin.readLineSync() ?? '').toLowerCase() == 'y';
    manager.tambah(KamarReguler(kode, tarif, bed));
    print('Kamar Reguler berhasil ditambahkan.');
  } else if (jenis == '2') {
    stdout.write('Akses Lounge VIP? (y/n): ');
    final vip = (stdin.readLineSync() ?? '').toLowerCase() == 'y';
    manager.tambah(KamarSuite(kode, tarif, vip));
    print('Kamar Suite berhasil ditambahkan.');
  } else {
    throw TarifTidakValidException('Jenis tidak valid (pilih 1 atau 2)');
  }
}
