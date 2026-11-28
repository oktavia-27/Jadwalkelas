import 'package:flutter/material.dart';
import 'views/splash_page.dart';

void main() => runApp(const JadwalKelasApp());

class JadwalKelasApp extends StatelessWidget {
  const JadwalKelasApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'JadwalKelas',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E75B6)),
        ),
        home: const SplashPage(),
      );
}
