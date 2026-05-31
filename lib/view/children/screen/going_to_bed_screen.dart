import 'package:flutter/material.dart';

class GoingToBedScreen extends StatefulWidget {
  const GoingToBedScreen({super.key});

  @override
  State<GoingToBedScreen> createState() => _GoingToBedScreenState();
}

class _GoingToBedScreenState extends State<GoingToBedScreen> {
  int _currentPage = 0;

  // محتوى قصة وقت النوم (Emoji + Text) كما في الفيديو
  final List<Map<String, String>> _pages = [
    {'emoji': '🌙', 'text': 'When it\'s night, it\'s time for bed!'},
    {'emoji': '👕', 'text': 'Put on your pajamas.'},
    {'emoji': '🦷', 'text': 'Brush your teeth.'},
    {'emoji': '🛌', 'text': 'Get into your cozy bed.'},
    {'emoji': '💤', 'text': 'Good night! Sweet dreams!'},
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6), // لون نيلي هادئ يناسب وقت النوم
      body: SafeArea(
        child: Column(
          children: [
            // ── الـ Header: زر الرجوع + العداد (1/5) ──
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
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                      ),
                      child: const Center(child: Icon(Icons.arrow_back, color: Color(0xFF3F51B5), size: 22)),
                    ),
                  ),
                  Text(
                    '${_currentPage + 1} / ${_pages.length}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF3F51B5)),
                  ),
                ],
              ),
            ),

            // ── المحتوى المركزي: الإيموجي والنص ──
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
                          color: Color(0xFF1A237E),
                          height: 1.4
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── زرار Next / Finish (يرجع 3 نجوم) ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
              child: GestureDetector(
                onTap: () {
                  if (_isLastPage) {
                    // إرسال 3 نجوم للصفحة الرئيسية عند إنهاء القصة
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
                      colors: [Color(0xFF3F51B5), Color(0xFF7986CB)], // تدرج أزرق ليلي
                      begin: Alignment.centerLeft, end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xFF3F51B5).withOpacity(0.35),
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