import 'kamar_hotel.dart';

class KamarReguler extends KamarHotel {
  bool fasilitasEkstraBed;

  KamarReguler(String kodeKamar, double tarifMalam, this.fasilitasEkstraBed)
      : super(kodeKamar, tarifMalam);

  @override
  void cetakDetail() {
    String statusBed = fasilitasEkstraBed ? 'Plus Ekstra Bed' : 'Tanpa Ekstra Bed';
    print('🛏️ TIPE REGULER | No: $kodeKamar | Info: $statusBed | Tarif: Rp$tarifMalam');
  }
}
