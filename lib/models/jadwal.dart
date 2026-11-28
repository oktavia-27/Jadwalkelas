class Jadwal {
  int? id;
  String hari, mapel, jam, guru, ruang;
  Jadwal({this.id, required this.hari, required this.mapel, required this.jam, required this.guru, required this.ruang});
  Map<String, dynamic> toMap() => {'id': id, 'hari': hari, 'mapel': mapel, 'jam': jam, 'guru': guru, 'ruang': ruang};
  factory Jadwal.fromMap(Map<String, dynamic> m) => Jadwal(
      id: m['id'], hari: m['hari'], mapel: m['mapel'], jam: m['jam'], guru: m['guru'], ruang: m['ruang']);
}
