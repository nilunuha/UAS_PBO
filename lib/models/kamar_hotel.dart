import '../exceptions/tarif_tidak_valid_exception.dart';

class KamarHotel {
  String _kodeKamar;
  double _tarifMalam;

  KamarHotel(this._kodeKamar, this._tarifMalam) {
    if (_kodeKamar.trim().isEmpty) {
      throw TarifTidakValidException('Kode kamar tidak boleh kosong');
    }
    if (_tarifMalam <= 0) {
      throw TarifTidakValidException('Tarif harus lebih besar dari nol');
    }
  }

  String get kodeKamar => _kodeKamar;
  double get tarifMalam => _tarifMalam;

  set kodeKamar(String value) {
    if (value.trim().isEmpty) {
      throw TarifTidakValidException('Kode kamar tidak boleh kosong');
    }
    _kodeKamar = value;
  }

  set tarifMalam(double tarifBaru) {
    if (tarifBaru <= 0) {
      throw TarifTidakValidException('Tarif tidak bisa kurang dari atau sama dengan nol!');
    }
    _tarifMalam = tarifBaru;
  }

  void cetakDetail() {
    print('Ruangan: $_kodeKamar | Tarif Dasar: Rp$_tarifMalam');
  }
}
