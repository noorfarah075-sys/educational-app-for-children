import 'package:flutter/material.dart';

class ColorDetailScreen extends StatelessWidget {
  final Color color;
  final String colorName;

  const ColorDetailScreen({
    super.key,
    required this.color,
    required this.colorName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color, // الخلفية بنفس لون الزرار
      appBar: AppBar(
        title: Text(
          colorName,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة كبيرة
            Icon(
              Icons.palette,
              size: 120,
              color: Colors.white.withOpacity(0.8),
            ),
            const SizedBox(height: 30),
            // اسم اللون
            Text(
              colorName,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 50),
            // زرار الرجوع
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text(
                'Back',
                style: TextStyle(fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: color,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
