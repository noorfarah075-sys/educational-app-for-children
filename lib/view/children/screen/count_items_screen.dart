import 'package:flutter/material.dart';
import 'dart:math';

class CountItemsScreen extends StatefulWidget {
  const CountItemsScreen({super.key});

  @override
  State<CountItemsScreen> createState() => _CountItemsScreenState();
}

class _CountItemsScreenState extends State<CountItemsScreen> {
  final Random _random = Random();
  final List<String> fruits = ['🍎', '🍓', '🍊', '🍋'];

  late String currentFruit;
  late int correctCount;
  late List<int> options;

  int currentRound = 0;
  final int totalRounds = 3;

  @override
  void initState() {
    super.initState();
    _generateLevel();
  }

  void _generateLevel() {
    setState(() {
      currentFruit = fruits[_random.nextInt(fruits.length)];
      correctCount = _random.nextInt(6) + 1; // رقم بين 1 و 6

      // إنشاء الـ options بدءاً من الإجابة الصحيحة
      options = [correctCount];
      while (options.length < 4) {
        int random = _random.nextInt(6) + 1;
        if (!options.contains(random)) options.add(random);
      }
      options.shuffle();
    });
  }

  void _checkAnswer(int selected) {
    if (selected == correctCount) {
      setState(() => currentRound++);
      if (currentRound < totalRounds) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) _generateLevel();
        });
      } else {
        _showWinDialog();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Try counting again! 😊'),
          duration: Duration(milliseconds: 500),
        ),
      );
    }
  }

  void _showWinDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      pageBuilder: (context, _, __) => Scaffold(
        backgroundColor: const Color(0xFFFFFDE7),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎊', style: TextStyle(fontSize: 80)),
              const Text('Great Job!',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.orange)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (_) => const Icon(Icons.star, color: Colors.amber, size: 45)),
              ),
              const SizedBox(height: 10),
              const Text('You earned 5 stars!', style: TextStyle(fontSize: 20, color: Colors.grey)),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, 5),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C853),
                  padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Continue',
                    style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    ).then((stars) {
      if (stars != null) Navigator.pop(context, stars);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.purple, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: List.generate(totalRounds, (index) => Icon(
                Icons.star,
                color: index < currentRound ? Colors.amber : Colors.grey[300],
                size: 35,
              )),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.format_list_numbered_rounded, size: 50, color: Colors.blue),
          ),
          const SizedBox(height: 10),
          const Text('Count Items',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2D3142))),
          const Text('How many do you see?', style: TextStyle(fontSize: 18, color: Colors.blueGrey)),

          const SizedBox(height: 30),

          // منطقة الفواكه
          Container(
            height: 150,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 15,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: List.generate(correctCount, (_) => Text(currentFruit, style: const TextStyle(fontSize: 50))),
            ),
          ),

          const Spacer(),

          // أزرار الأرقام
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 1.4,
              physics: const NeverScrollableScrollPhysics(),
              children: options.map((num) => InkWell(
                onTap: () => _checkAnswer(num),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF4ADE80),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Center(
                    child: Text('$num',
                        style: const TextStyle(fontSize: 45, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}