import 'package:flutter/material.dart';

class Praktikum22ResponsiveRowColumn extends StatefulWidget {
  const Praktikum22ResponsiveRowColumn({super.key});

  @override
  State<Praktikum22ResponsiveRowColumn> createState() =>
      _Praktikum22ResponsiveRowColumnState();
}

class _Praktikum22ResponsiveRowColumnState
    extends State<Praktikum22ResponsiveRowColumn> {
  int? _selectedBox;

  void _onBoxTap(int index) {
    setState(() {
      _selectedBox = _selectedBox == index ? null : index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout Responsif (Row & Column)'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(isMobile ? Icons.smartphone : Icons.tablet_mac, size: 16),
                const SizedBox(width: 6),
                Text(
                  '${width.toInt()}px',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade50, Colors.white],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildHeader(isMobile),
            const SizedBox(height: 24),
            _buildInstruction(),
            const SizedBox(height: 24),

            // Layout Responsif
            isMobile
                ? Column(children: _buildBoxes())
                : IntrinsicHeight(child: Row(children: _buildBoxes())),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isMobile
              ? [Colors.green.shade400, Colors.green.shade600]
              : [Colors.blue.shade400, Colors.blue.shade600],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isMobile ? Colors.green : Colors.blue).withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            isMobile ? Icons.view_column : Icons.view_stream,
            color: Colors.white,
            size: 40,
          ),
          const SizedBox(height: 12),
          Text(
            isMobile ? 'Mode Column' : 'Mode Row',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isMobile ? '< 600px (Mobile)' : '≥ 600px (Tablet/Web)',
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstruction() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.touch_app, color: Colors.amber.shade700),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Tap pada box untuk melihat detail!',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBoxes() {
    final boxes = [
      {
        'title': 'Box 1',
        'subtitle': 'Favorite Items',
        'icon': Icons.favorite,
        'color': Colors.red,
        'count': '128',
      },
      {
        'title': 'Box 2',
        'subtitle': 'Star Ratings',
        'icon': Icons.star,
        'color': Colors.green,
        'count': '256',
      },
    ];

    return List.generate(boxes.length, (index) {
      final box = boxes[index];
      final isSelected = _selectedBox == index;

      return Expanded(
        child: GestureDetector(
          onTap: () => _onBoxTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.only(
              bottom: index == 0 ? 16 : 0,
              right: index == 0 ? 8 : 0,
              left: index == 1 ? 8 : 0,
            ),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  box['color'] as Color,
                  (box['color'] as Color).withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  duration: const Duration(milliseconds: 300),
                  scale: isSelected ? 1.2 : 1.0,
                  child: Icon(
                    box['icon'] as IconData,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  box['title'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  box['subtitle'] as String,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    box['count'] as String,
                    style: TextStyle(
                      color: box['color'] as Color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
