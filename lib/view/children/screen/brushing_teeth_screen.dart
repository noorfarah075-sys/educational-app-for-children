import 'package:flutter/material.dart';

class BrushingTeethScreen extends StatefulWidget {
  const BrushingTeethScreen({super.key});

  @override
  State<BrushingTeethScreen> createState() => _BrushingTeethScreenState();
}

class _BrushingTeethScreenState extends State<BrushingTeethScreen> {
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {'emoji': '🌅', 'text': 'Every morning, we brush our teeth!'},
    {'emoji': '🦷', 'text': 'Put toothpaste on the brush.'},
    {'emoji': '🔄', 'text': 'Brush in circles, up and down!'},
    {'emoji': '💧', 'text': 'Rinse your mouth with water.'},
    {'emoji': '✨', 'text': 'Great job! Your teeth are clean!'},
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      body: SafeArea(
        child: Column(
          children: [
            // الـ Header: الرجوع والعداد
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_currentPage > 0) {
                        setState(() => _currentPage--);
                      } else {
                        Navigator.pop(context); // يرجع بدون إضافة نجوم لو خرجت بدري
                      }
                    },
                    child: Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                      ),
                      child: const Center(child: Icon(Icons.arrow_back, color: Color(0xFF7C3AED), size: 22)),
                    ),
                  ),
                  Text(
                    '${_currentPage + 1} / ${_pages.length}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF7C3AED)),
                  ),
                ],
              ),
            ),

            // المحتوى
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_pages[_currentPage]['emoji']!, style: const TextStyle(fontSize: 100)),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    child: Text(
                      _pages[_currentPage]['text']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E1B4B), height: 1.4),
                    ),
                  ),
                ],
              ),
            ),

            // زرار Next / Finish
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
              child: GestureDetector(
                onTap: () {
                  if (_isLastPage) {
                    // التعديل المطلوب: نرسل 3 نجوم فقط عند الانتهاء من القصة
                    Navigator.pop(context, 3);
                  } else {
                    setState(() => _currentPage++);
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7C3AED), Color(0xFFEC4899)],
                      begin: Alignment.centerLeft, end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.35), blurRadius: 12, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _isLastPage ? 'Finish' : 'Next',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}