import 'dart:io';
import '../exceptions/tarif_tidak_valid_exception.dart';
import 'agen_hotel.dart';
import '../controllers/manager.dart';

class AgenConcierge extends AgenHotel {
  @override
  String get namaPeran => 'Agen Concierge (Rekomendasi)';

  @override
  void jalankan(Manager manager) {
    stdout.write('Budget maksimal (Rp): ');
    final budgetStr = stdin.readLineSync() ?? '';
    final budget = double.tryParse(budgetStr);
    if (budget == null) {
      throw TarifTidakValidException('Budget harus berupa angka');
    }

    final kandidat = manager.kamar.where((k) => k.tarifMalam <= budget);
    if (kandidat.isEmpty) {
      print('Concierge: maaf, tak ada kamar dalam budget Rp$budget.');
      return;
    }

    final terbaik = kandidat.reduce((a, b) => a.tarifMalam < b.tarifMalam ? a : b);
    print('Concierge merekomendasikan:');
    terbaik.cetakDetail();
  }
}
