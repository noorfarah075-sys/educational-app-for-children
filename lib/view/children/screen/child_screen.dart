
import 'package:educational_app_for_children/view/children/widget/item_button_widget.dart';
import 'package:flutter/material.dart';
import '../../../core/app_routes.dart';
import '../../../core/app_colors.dart';


class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});

  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  // العداد الرئيسي الذي يجمع النجوم من كل الأنشطة
  int totalStars = 0;

  // قائمة الأنشطة المكتملة
  List<String> activities = [];

  // الدالة السحرية: تفتح الصفحة وتنتظر "النتيجة" المرتجعة (سواء 3 أو 5) لجمعها
  Future<void> _playGame(String route, String activityName) async {
    final dynamic result = await Navigator.pushNamed(context, route);

    // إذا رجعت الصفحة بنتيجة (رقم)، نقوم بإضافته للمجموع الكلي وتحديث الشاشة
    if (result != null && result is int) {
      setState(() {
        totalStars += result;
        activities.insert(0, 'Completed: $activityName (+$result ⭐)');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: Column(
        children: [
          // ── الـ Header العلوي: زر الرجوع + عداد النجوم التراكمي ──
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // ✅ التعديل: تغيير من pushNamed إلى pop مع إرجاع البيانات
                IconButton(
                  icon: const Icon(Icons.home, color: Colors.purple, size: 35),
                  onPressed: () {
                    Navigator.pop(context, {
                      'totalStars': totalStars,
                      'completedActivities': activities,
                    });
                  },
                ),
                // وعاء عرض النجوم
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 30),
                      const SizedBox(width: 8),
                      Text(
                        '$totalStars',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // محتوى الصفحة القابل للتمرير (ListView)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                // ── قسم الألعاب: تعطي 5 نجوم عند الانتهاء ──
                _buildSectionHeader('Games', Icons.videogame_asset_rounded, Colors.orange),
                const SizedBox(height: 15),
                ItemButtonWidget(
                  title: 'Match Colors',
                  emoji: '🎨',
                  gradientColors: const [AppColors.buttonPink, AppColors.buttonPink2],
                  onTap: () => _playGame(AppRoutes.matchColors, 'Match Colors'),
                ),
                const SizedBox(height: 12),
                ItemButtonWidget(
                  title: 'Find Shapes',
                  emoji: '⭐',
                  gradientColors: const [AppColors.buttonBlue, AppColors.buttonBlue2],
                  onTap: () => _playGame(AppRoutes.findShapes, 'Find Shapes'),
                ),
                const SizedBox(height: 12),
                ItemButtonWidget(
                  title: 'Count Items',
                  emoji: '🔢',
                  gradientColors: const [AppColors.buttonGreen, AppColors.buttonGreen2],
                  onTap: () => _playGame(AppRoutes.countItems, 'Count Items'),
                ),

                const SizedBox(height: 30),

                // ── قسم القصص: تعطي 3 نجوم عند الانتهاء ──
                _buildSectionHeader('Stories', Icons.menu_book_rounded, Colors.blue),
                const SizedBox(height: 15),
                ItemButtonWidget(
                  title: 'Brushing Teeth',
                  emoji: '🦷',
                  gradientColors: const [AppColors.buttonPurple, AppColors.buttonPurple2],
                  onTap: () => _playGame(AppRoutes.brushingTeeth, 'Brushing Teeth'),
                ),
                const SizedBox(height: 12),
                ItemButtonWidget(
                  title: 'Washing Hands',
                  emoji: '🧼',
                  gradientColors: const [AppColors.buttonOrange, AppColors.buttonOrange2],
                  onTap: () => _playGame(AppRoutes.washingHands, 'Washing Hands'),
                ),
                const SizedBox(height: 12),
                ItemButtonWidget(
                  title: 'Going to Bed',
                  emoji: '🌙',
                  gradientColors: const [AppColors.buttonIndigo, AppColors.buttonIndigo2],
                  onTap: () => _playGame(AppRoutes.goingToBed, 'Going to Bed'),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت مساعدة لرسم عنوان القسم (Games / Stories)
  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3142),
          ),
        ),
      ],
    );
  }
}