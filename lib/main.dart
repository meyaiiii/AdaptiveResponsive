import 'package:flutter/material.dart';

import 'praktikum2_1_mediaquery.dart';
import 'praktikum2_2_responsive_row_column.dart';
import 'praktikum2_3_layoutbuilder.dart';
import 'praktikum2_4_grid_adaptive.dart';
import 'praktikum2_5_mini_project_responsive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Desain Adaptif & Responsif',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2 - Menu Utama'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuCard(
            context,
            '2.1 - MediaQuery',
            'Membaca ukuran layar perangkat',
            Icons.phone_android,
            Colors.blue,
            const Praktikum21Mediaquery(),
          ),
          _buildMenuCard(
            context,
            '2.2 - Responsif Dasar',
            'Column → Row berdasarkan ukuran layar',
            Icons.view_column,
            Colors.green,
            const Praktikum22ResponsiveRowColumn(),
          ),
          _buildMenuCard(
            context,
            '2.3 - LayoutBuilder',
            'Responsif lokal pada widget tertentu',
            Icons.dashboard,
            Colors.orange,
            const Praktikum23LayoutBuilder(),
          ),
          _buildMenuCard(
            context,
            '2.4 - Grid Adaptif',
            'Jumlah kolom otomatis menyesuaikan',
            Icons.grid_view,
            Colors.purple,
            const Praktikum24GridAdaptive(),
          ),
          _buildMenuCard(
            context,
            '2.5 - Mini Project',
            'Kombinasi List & Grid responsif',
            Icons.apps,
            Colors.red,
            const Praktikum25MiniProject(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}