import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'common.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final u = TextEditingController(), p = TextEditingController();
  // Akun kelas bersama (single class account)
  static const akunUser = 'xiipplg1', akunPass = 'pplg123';

  Future<void> masuk() async {
    if (u.text.trim() == akunUser && p.text == akunPass) {
      (await SharedPreferences.getInstance()).setBool('login', true);
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Username atau password salah')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: biru,
        body: SafeArea(
          child: Column(children: [
            const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Text('Login', style: TextStyle(color: Colors.white, fontSize: 22))),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                child: ListView(children: [
                  const SizedBox(height: 60),
                  const Text('Single Class Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  const Text('Username Kelas'),
                  const SizedBox(height: 4),
                  TextField(controller: u, decoration: inputDeco()),
                  const SizedBox(height: 12),
                  const Text('Password'),
                  const SizedBox(height: 4),
                  TextField(controller: p, obscureText: true, decoration: inputDeco()),
                  const SizedBox(height: 20),
                  tombol('Masuk', masuk),
                  const SizedBox(height: 12),
                  const Text('Demo: xiipplg1 / pplg123',
                      textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
                ]),
              ),
            ),
          ]),
        ),
      );
}
