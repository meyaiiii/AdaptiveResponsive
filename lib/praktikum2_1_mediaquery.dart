import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Praktikum21Mediaquery extends StatefulWidget {
  const Praktikum21Mediaquery({super.key});

  @override
  State<Praktikum21Mediaquery> createState() =>
      _Praktikum21MediaqueryState();
}

class _Praktikum21MediaqueryState
    extends State<Praktikum21Mediaquery>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  String _selectedInfo = 'Lebar Layar';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final orientation = MediaQuery.of(context).orientation;
    final pixelRatio = MediaQuery.of(context).devicePixelRatio;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediaQuery Explorer'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 20),

              _buildInfoCard(
                'Lebar Layar',
                '${width.toInt()} px',
                Icons.open_in_full,
                Colors.blue,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                'Tinggi Layar',
                '${height.toInt()} px',
                Icons.straighten,
                Colors.green,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                'Orientasi',
                orientation == Orientation.portrait
                    ? 'Portrait'
                    : 'Landscape',
                Icons.screen_rotation,
                Colors.orange,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                'Pixel Ratio',
                pixelRatio.toStringAsFixed(2),
                Icons.hd,
                Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final isSelected = _selectedInfo == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedInfo = label;
        });
        HapticFeedback.lightImpact();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 3,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 16),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
