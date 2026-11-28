import 'package:flutter/material.dart';
import 'common.dart';
import 'dashboard_page.dart';
import 'menu_page.dart';
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 1; // mulai dari Dashboard

  @override
  Widget build(BuildContext context) {
    final pages = [const MenuPage(), const DashboardPage(), const ProfilPage()];
    return Scaffold(
      body: pages[tab], // dibuat ulang tiap pindah tab -> data selalu segar
      bottomNavigationBar: NavigationBar(
        backgroundColor: biru,
        indicatorColor: Colors.white24,
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list, color: Colors.white70), selectedIcon: Icon(Icons.list, color: Colors.white), label: 'Menu'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined, color: Colors.white70), selectedIcon: Icon(Icons.assignment, color: Colors.white), label: 'Jadwal'),
          NavigationDestination(icon: Icon(Icons.person_outline, color: Colors.white70), selectedIcon: Icon(Icons.person, color: Colors.white), label: 'Profil'),
        ],
      ),
    );
  }
}
