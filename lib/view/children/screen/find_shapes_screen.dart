import 'package:flutter/material.dart';

class FindShapesScreen extends StatefulWidget {
  const FindShapesScreen({super.key});

  @override
  State<FindShapesScreen> createState() => _FindShapesScreenState();
}

class _FindShapesScreenState extends State<FindShapesScreen> {
  // قائمة الأشكال المتاحة
  final List<Map<String, dynamic>> allShapes = [
    {'name': 'Star', 'icon': Icons.star},
    {'name': 'Circle', 'icon': Icons.circle},
    {'name': 'Square', 'icon': Icons.square},
    {'name': 'Triangle', 'icon': Icons.change_history}, // أيقونة المثلث
    {'name': 'Heart', 'icon': Icons.favorite},
    {'name': 'Diamond', 'icon': Icons.diamond},
  ];

  late Map<String, dynamic> targetShape;
  int currentRound = 0;
  final int totalRounds = 3;

  @override
  void initState() {
    super.initState();
    _generateNewLevel();
  }

  void _generateNewLevel() {
    setState(() {
      targetShape = (List.from(allShapes)..shuffle()).first;
    });
  }

  void _onShapeSelected(String shapeName) {
    if (shapeName == targetShape['name']) {
      setState(() {
        currentRound++;
      });

      if (currentRound < totalRounds) {
        Future.delayed(const Duration(milliseconds: 400), () {
          _generateNewLevel();
        });
      } else {
        _showFullSuccessPage();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Not this one! 🧐'), duration: Duration(milliseconds: 400)),
      );
    }
  }

  void _showFullSuccessPage() {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      pageBuilder: (context, anim1, anim2) {
        return Scaffold(
          backgroundColor: const Color(0xFFFFFDE7),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🎊', style: TextStyle(fontSize: 80)),
                const SizedBox(height: 10),
                const Text('Great Job!', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.orangeAccent)),
                const SizedBox(height: 20),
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
                    onPressed: () => Navigator.pop(context, 5),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C853),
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
          const Icon(Icons.star_outline, size: 70, color: Colors.blueAccent),
          const Text('Find Shapes', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('Find the matching shape!', style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 30),
          const Text('Find this shape:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          // شكل الهدف المطلوب البحث عنه
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.purple.shade100, width: 2),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Icon(targetShape['icon'], size: 60, color: Colors.amber),
          ),
          const SizedBox(height: 40),
          // شبكة الأشكال الـ 6
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 40),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: allShapes.map((shape) {
                return GestureDetector(
                  onTap: () => _onShapeSelected(shape['name']),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.purple.shade50, width: 2),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
                    ),
                    child: Icon(shape['icon'], size: 50, color: Colors.black87),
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