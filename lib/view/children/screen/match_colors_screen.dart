import 'package:flutter/material.dart';

class MatchColorsScreen extends StatefulWidget {
  const MatchColorsScreen({super.key});

  @override
  State<MatchColorsScreen> createState() => _MatchColorsScreenState();
}

class _MatchColorsScreenState extends State<MatchColorsScreen> {
  final List<Color> allColors = [
    Colors.red, Colors.blue, Colors.green,
    Colors.yellow, Colors.purple, Colors.orange
  ];

  late Color targetColor;
  int currentRound = 0;
  final int totalRounds = 3; // 3 أدوار فقط كما طلبت

  @override
  void initState() {
    super.initState();
    _generateNewLevel();
  }

  void _generateNewLevel() {
    setState(() {
      targetColor = (List.from(allColors)..shuffle()).first;
    });
  }

  void _onColorSelected(Color color) {
    if (color == targetColor) {
      setState(() {
        currentRound++; // تلوين نجمة في الـ AppBar
      });

      if (currentRound < totalRounds) {
        Future.delayed(const Duration(milliseconds: 400), () {
          _generateNewLevel();
        });
      } else {
        _showFullSuccessPage(); // إظهار صفحة الفوز الكاملة
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Try again! 🔄'), duration: Duration(milliseconds: 400)),
      );
    }
  }

  void _showFullSuccessPage() {
    // عرض واجهة الفوز كـ Full Screen Overlay
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      pageBuilder: (context, anim1, anim2) {
        return Scaffold(
          backgroundColor: const Color(0xFFFFFDE7), // خلفية فاتحة مبهجة
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🎉', style: TextStyle(fontSize: 80)),
                const SizedBox(height: 10),
                const Text(
                  'Great Job!',
                  style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.orangeAccent),
                ),
                const SizedBox(height: 20),
                // 5 نجوم ذهبية
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) => const Icon(Icons.star, color: Color(0xFFFFD700), size: 50)),
                ),
                const SizedBox(height: 20),
                const Text('You earned 5 stars!', style: TextStyle(fontSize: 22, color: Colors.blueGrey)),
                const SizedBox(height: 50),
                SizedBox(
                  width: 220,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, 5), // نرسل القيمة 5
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C853), // أخضر زاهي
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text('Continue', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((starsResult) {
      // عندما نخرج من واجهة الفوز، نخرج من صفحة اللعبة ونأخذ النجوم معنا
      if (starsResult != null) Navigator.pop(context, starsResult);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.purple, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: List.generate(totalRounds, (index) => Icon(
                  Icons.star,
                  color: index < currentRound ? Colors.amber : Colors.grey.shade300,
                  size: 35
              )),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Icon(Icons.palette, size: 70, color: Colors.pinkAccent),
          const Text('Match Colors', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('Tap the matching color!', style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 30),
          const Text('Find this color:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              color: targetColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 8),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 40),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: allColors.map((color) {
                return GestureDetector(
                  onTap: () => _onColorSelected(color),
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}