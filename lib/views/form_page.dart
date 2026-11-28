import 'package:flutter/material.dart';
import '../models/jadwal.dart';
import '../services/db_service.dart';
import 'common.dart';

class FormPage extends StatefulWidget {
  final Jadwal? jadwal; // null = tambah, ada = edit
  final String? hari;
  const FormPage({super.key, this.jadwal, this.hari});
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final key = GlobalKey<FormState>();
  late String? hari = widget.jadwal?.hari ?? widget.hari;
  late final mapel = TextEditingController(text: widget.jadwal?.mapel);
  late final jam = TextEditingController(text: widget.jadwal?.jam);
  late final guru = TextEditingController(text: widget.jadwal?.guru);
  late final ruang = TextEditingController(text: widget.jadwal?.ruang);

  String? wajib(String? v) => (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

  Future<void> simpan() async {
    if (!key.currentState!.validate()) return;
    final j = Jadwal(
        id: widget.jadwal?.id, hari: hari!, mapel: mapel.text.trim(),
        jam: jam.text.trim(), guru: guru.text.trim(), ruang: ruang.text.trim());
    widget.jadwal == null ? await DbService.insert(j) : await DbService.update(j);
    if (mounted) Navigator.pop(context, true);
  }

  Widget field(String label, TextEditingController c, {String? hint}) => Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label),
        const SizedBox(height: 4),
        TextFormField(controller: c, validator: wajib, decoration: inputDeco().copyWith(hintText: hint)),
        const SizedBox(height: 12),
      ]);

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: biru,
        appBar: AppBar(
            backgroundColor: biru, foregroundColor: Colors.white, centerTitle: true,
            title: Text(widget.jadwal == null ? 'Form Input' : 'Edit Jadwal')),
        body: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: Form(
            key: key,
            child: ListView(children: [
              const Text('Hari'),
              const SizedBox(height: 4),
              DropdownButtonFormField<String>(
                value: hari, decoration: inputDeco(),
                validator: (v) => v == null ? 'Pilih hari' : null,
                items: hariList.map((h) => DropdownMenuItem(value: h, child: Text(h))).toList(),
                onChanged: (v) => hari = v,
              ),
              const SizedBox(height: 12),
              field('Mata Pelajaran', mapel),
              field('Jam Pelajaran', jam, hint: 'contoh: 07:00 - 08:30'),
              field('Nama Guru', guru),
              field('Ruang Kelas', ruang),
              const SizedBox(height: 8),
              tombol('Simpan', simpan),
            ]),
          ),
        ),
      );
}
