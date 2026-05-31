import 'package:flutter/material.dart';

class WashingHandsScreen extends StatefulWidget {
  const WashingHandsScreen({super.key});

  @override
  State<WashingHandsScreen> createState() => _WashingHandsScreenState();
}

class _WashingHandsScreenState extends State<WashingHandsScreen> {
  int _currentPage = 0;

  // محتوى قصة غسل اليدين (Emoji + Text)
  final List<Map<String, String>> _pages = [
    {'emoji': '🧼', 'text': 'First, we wet our hands with water.'},
    {'emoji': '🫧', 'text': 'Apply soap and make lots of bubbles!'},
    {'emoji': '🖐️', 'text': 'Rub your hands together for 20 seconds.'},
    {'emoji': '🌊', 'text': 'Rinse the soap away with clean water.'},
    {'emoji': '✨', 'text': 'Dry your hands. Now they are germ-free!'},
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA), // لون أزرق فاتح مريح (مناسب للمياه)
      body: SafeArea(
        child: Column(
          children: [
            // ── الـ Header: الرجوع والعداد ──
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
                        Navigator.pop(context); // يرجع بدون نجوم
                      }
                    },
                    child: Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                      ),
                      child: const Center(child: Icon(Icons.arrow_back, color: Color(0xFF0288D1), size: 22)),
                    ),
                  ),
                  Text(
                    '${_currentPage + 1} / ${_pages.length}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0288D1)),
                  ),
                ],
              ),
            ),

            // ── المحتوى المركزي ──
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
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF01579B),
                          height: 1.4
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── زرار Next / Finish (النظام السحري: 3 نجوم) ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
              child: GestureDetector(
                onTap: () {
                  if (_isLastPage) {
                    // هنا التعديل: نرسل 3 نجوم فقط عند إنهاء القصة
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
                      colors: [Color(0xFF4FC3F7), Color(0xFF0288D1)], // تدرج ألوان مائية
                      begin: Alignment.centerLeft, end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xFF0288D1).withOpacity(0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 5)
                      ),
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