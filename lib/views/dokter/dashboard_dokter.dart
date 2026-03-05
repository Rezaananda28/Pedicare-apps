import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dokter/janji/janji_page.dart';
import 'package:apps_pedicare/views/dokter/profile/profile_dokter_page.dart';

class DashboardDokter extends StatefulWidget {
  final String idDokter;

  const DashboardDokter({super.key, required this.idDokter});

  @override
  State<DashboardDokter> createState() => _DashboardDokterState();
}

class _DashboardDokterState extends State<DashboardDokter> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HaloJanji(idDokter: widget.idDokter), // ✅ perbaikan: oper idDokter
      ProfileDokter(idDokter: widget.idDokter),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Janji',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
