class KamarTidakDitemukanException implements Exception {
  final String pesan;
  KamarTidakDitemukanException(this.pesan);
  @override
  String toString() => 'KamarTidakDitemukanException: $pesan';
}
