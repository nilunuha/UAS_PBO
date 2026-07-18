import '../exceptions/data_anomali_exception.dart';
import 'agen_hotel.dart';
import '../controllers/manager.dart';

class AgenAuditor extends AgenHotel {
  @override
  String get namaPeran => 'Agen Auditor (Validasi Data)';

  @override
  void jalankan(Manager manager) {
    final kamar = manager.kamar;
    if (kamar.isEmpty) {
      print('Auditor: tidak ada data untuk diaudit.');
      return;
    }

    final rataRata = kamar.fold(0.0, (total, k) => total + k.tarifMalam) / kamar.length;
    final anomali = kamar.where((k) => k.tarifMalam > rataRata * 3);

    if (anomali.isNotEmpty) {
      throw DataAnomaliException('Ditemukan ${anomali.length} kamar dengan tarif anomali (>3x rata-rata).');
    }

    print('Auditor: data normal. Rata-rata tarif Rp${rataRata.toStringAsFixed(0)}.');
  }
}
