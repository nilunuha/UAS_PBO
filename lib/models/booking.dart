import 'kamar_hotel.dart';

class Booking {
  String namaPelanggan;
  KamarHotel kamarDipesan;

  Booking(this.namaPelanggan, this.kamarDipesan);

  void notaPemesanan() {
    print('Nama Pelanggan : $namaPelanggan');
    kamarDipesan.cetakDetail();
  }
}
