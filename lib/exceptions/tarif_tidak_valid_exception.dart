class TarifTidakValidException implements Exception {
  final String pesan;
  TarifTidakValidException(this.pesan);
  @override
  String toString() => 'TarifTidakValidException: $pesan';
}
