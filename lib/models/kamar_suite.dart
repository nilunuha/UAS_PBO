import 'kamar_hotel.dart';

class KamarSuite extends KamarHotel {
  bool aksesLoungeVIP;

  KamarSuite(String kodeKamar, double tarifMalam, this.aksesLoungeVIP)
      : super(kodeKamar, tarifMalam);

  @override
  void cetakDetail() {
    String statusLounge = aksesLoungeVIP ? 'Termasuk Akses Lounge' : 'Tanpa Lounge';
    print('👑 TIPE SUITE   | No: $kodeKamar | Info: $statusLounge | Tarif: Rp$tarifMalam');
  }
}
