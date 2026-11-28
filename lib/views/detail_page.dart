import 'package:flutter/material.dart';
import '../models/jadwal.dart';
import '../services/db_service.dart';
import 'common.dart';
import 'form_page.dart';

class DetailPage extends StatelessWidget {
  final Jadwal jadwal;
  const DetailPage({super.key, required this.jadwal});

  Widget baris(String l, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(v),
          const Divider(),
        ]),
      );

  Future<void> hapus(BuildContext context) async {
    final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
              title: const Text('Hapus jadwal?'),
              content: Text('Jadwal ${jadwal.mapel} akan dihapus.'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
                TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus')),
              ],
            ));
    if (ok == true) {
      await DbService.delete(jadwal.id!);
      if (context.mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: biru,
        appBar: AppBar(
            backgroundColor: biru, foregroundColor: Colors.white, centerTitle: true,
            title: const Text('Detail Informasi')),
        body: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: ListView(children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  baris('Mata Pelajaran', jadwal.mapel),
                  baris('Hari & Jam', '${jadwal.hari}, ${jadwal.jam}'),
                  baris('Guru Pengampu', jadwal.guru),
                  baris('Ruang Kelas', jadwal.ruang),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: tombol('Edit', () async {
                  if (await Navigator.push(context, MaterialPageRoute(builder: (_) => FormPage(jadwal: jadwal))) == true && context.mounted) {
                    Navigator.pop(context, true);
                  }
                }),
              ),
              const SizedBox(width: 12),
              Expanded(child: tombol('Hapus', () => hapus(context), color: Colors.red)),
            ]),
          ]),
        ),
      );
}
