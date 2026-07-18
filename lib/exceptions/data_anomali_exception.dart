class DataAnomaliException implements Exception {
  final String pesan;
  DataAnomaliException(this.pesan);
  @override
  String toString() => 'DataAnomaliException: $pesan';
}
