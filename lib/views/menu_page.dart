import 'package:flutter/material.dart';
import '../models/jadwal.dart';
import '../services/db_service.dart';
import 'common.dart';
import 'detail_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<Jadwal> data = [];
  String? pilih;

  @override
  void initState() {
    super.initState();
    muat();
  }

  Future<void> muat() async {
    final r = await DbService.getAll();
    if (mounted) setState(() => data = r);
  }

  @override
  Widget build(BuildContext context) {
    final hariTampil = pilih == null ? hariList : [pilih!];
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(children: [
        Container(
          width: double.infinity, color: biru,
          padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 16, 16, 12),
          child: const Column(children: [
            Text('JadwalKelas', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
            Text('Halaman Menu', style: TextStyle(color: Colors.white70)),
          ]),
        ),
        Container(
          color: const Color(0xFF1F5F9F),
          child: Row(
            children: hariList.map((h) => Expanded(
                child: InkWell(
                  onTap: () => setState(() => pilih = pilih == h ? null : h),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                        border: Border(bottom: BorderSide(color: pilih == h ? Colors.white : Colors.transparent, width: 3))),
                    child: Text(h, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ))).toList(),
          ),
        ),
        Expanded(
          child: ListView(padding: const EdgeInsets.all(12), children: [
            Wrap(
              spacing: 12, runSpacing: 12,
              children: hariTampil.map((h) {
                final items = data.where((e) => e.hari == h).toList();
                return Container(
                  width: (MediaQuery.of(context).size.width - 36) / 2,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white, borderRadius: BorderRadius.circular(12),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)]),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(h, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 6),
                    if (items.isEmpty) const Text('Kosong', style: TextStyle(color: Colors.grey)),
                    ...items.asMap().entries.map((e) => GestureDetector(
                          onTap: () async {
                            if (await Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(jadwal: e.value))) == true) muat();
                          },
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                            decoration: BoxDecoration(
                                color: warnaMapel[e.key % warnaMapel.length].withOpacity(0.6),
                                borderRadius: BorderRadius.circular(6)),
                            child: Text(e.value.mapel,
                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, color: Colors.white)),
                          ),
                        )),
                  ]),
                );
              }).toList(),
            ),
          ]),
        ),
      ]),
    );
  }
}
