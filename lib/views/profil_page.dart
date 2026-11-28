import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'common.dart';
import 'login_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> logout(BuildContext context) async {
    (await SharedPreferences.getInstance()).setBool('login', false);
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: biru,
        body: SafeArea(
          child: Column(children: [
            const Padding(
                padding: EdgeInsets.all(20),
                child: Text('JadwalKelas', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold))),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                child: Column(children: [
                  Card(
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(children: [
                        const CircleAvatar(radius: 45, backgroundColor: biru, child: Icon(Icons.person, size: 55, color: Colors.white)),
                        const SizedBox(height: 12),
                        const Text('XII PPLG 1', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        const Text('Wali Kelas: -'),
                        const SizedBox(height: 14),
                        const Text('Tahun Ajaran: 2026/2027', style: TextStyle(fontWeight: FontWeight.bold)),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(width: 180, child: tombol('Logout', () => logout(context), color: Colors.red)),
                ]),
              ),
            ),
          ]),
        ),
      );
}
