import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dashboard/home/riwayat.dart';
import 'package:apps_pedicare/views/dashboard/home/layanan.dart';
import 'package:apps_pedicare/views/dashboard/home/jadwal.dart';
import 'package:apps_pedicare/views/dashboard/home/detail_janji.dart';
import 'package:apps_pedicare/views/dashboard/home/klinik.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: Stack(
        children: [
          // Blue Background
          Container(
            width: double.infinity,
            height: 210,
            decoration: const BoxDecoration(color: Color(0xFF81B3FE)),
          ),
          // Content
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                const Text(
                  'Halo, Reza',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                // Menu Items
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMenuItem(
                        context,
                        'Riwayat',
                        Icons.history,
                        Color(0xFFD4F5E9),
                        RiwayatPage(),
                      ),
                      _buildMenuItem(
                        context,
                        'Layanan',
                        Icons.support_agent,
                        Color(0xFFFFF1CC),
                        LayananPage(),
                      ),
                      _buildMenuItem(
                        context,
                        'Jadwal',
                        Icons.schedule,
                        Color(0xFFD9F2FF),
                        JadwalPage(),
                      ),
                      _buildMenuItem(
                        context,
                        'Klinik',
                        Icons.health_and_safety,
                        Color(0xFFFFE6E9),
                        KlinikPage(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Appointment Card
                GestureDetector(
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailJanjiPage(),
                        ),
                      ),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF81B3FE),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: const [
                          Icon(
                            Icons.calendar_today,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              'Janji\nDetail janji hari ini',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    Color bgColor,
    Widget page,
  ) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            ),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: Colors.grey[700], size: 30),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
