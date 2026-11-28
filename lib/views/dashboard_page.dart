import 'package:flutter/material.dart';
import '../models/jadwal.dart';
import '../services/db_service.dart';
import 'common.dart';
import 'form_page.dart';
import 'detail_page.dart';

// Seragam sesuai hari
const seragamHari = {
  'Senin': 'Putih Abu, Dasi & Sabuk, Almamater',
  'Selasa': 'Putih Abu',
  'Rabu': 'Kejuruan',
  'Kamis': 'Batik',
  'Jumat': 'Pramuka',
};

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late String hari;
  List<Jadwal> data = [];

  @override
  void initState() {
    super.initState();
    final w = DateTime.now().weekday; // 1=Senin
    hari = w <= 5 ? hariList[w - 1] : 'Senin';
    muat();
  }

  Future<void> muat() async {
    final r = await DbService.getAll(hari: hari);
    if (mounted) setState(() => data = r);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: biru,
        appBar: AppBar(
            backgroundColor: biru, foregroundColor: Colors.white, centerTitle: true,
            title: const Text('Dashboard')),
        floatingActionButton: FloatingActionButton(
          backgroundColor: biru, foregroundColor: Colors.white,
          onPressed: () async {
            if (await Navigator.push(context, MaterialPageRoute(builder: (_) => FormPage(hari: hari))) == true) muat();
          },
          child: const Icon(Icons.add),
        ),
        body: Column(children: [
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: hariList
                  .map((h) => Padding(
                        padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                        child: ChoiceChip(
                          label: Text(h),
                          selected: h == hari,
                          onSelected: (_) { hari = h; muat(); },
                        ),
                      ))
                  .toList(),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              child: Column(children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: const Color(0xFFFFF4D6), borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [
                    const Icon(Icons.checkroom, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Text('Seragam $hari: ${seragamHari[hari] ?? '-'}',
                            style: const TextStyle(fontWeight: FontWeight.w600))),
                  ]),
                ),
                Expanded(
                  child: data.isEmpty
                      ? Center(child: Text('Belum ada jadwal hari $hari.\nTekan + untuk menambah.', textAlign: TextAlign.center))
                      : ListView.builder(
                          padding: const EdgeInsets.all(14),
                          itemCount: data.length,
                          itemBuilder: (_, i) {
                            final j = data[i];
                            return Card(
                              color: biruMuda, elevation: 1, margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(14),
                                title: Text('Jam ${j.jam}', style: const TextStyle(fontSize: 13)),
                                subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(j.mapel, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                                  const SizedBox(height: 6),
                                  Text(j.guru), Text(j.ruang),
                                ]),
                                onTap: () async {
                                  if (await Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(jadwal: j))) == true) muat();
                                },
                              ),
                            );
                          },
                        ),
                ),
              ]),
            ),
          ),
        ]),
      );
}
