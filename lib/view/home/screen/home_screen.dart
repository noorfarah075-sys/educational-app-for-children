import 'package:flutter/material.dart';
import '../../../model/role_model.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_routes.dart';
import '../widget/role_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // تخزين بيانات الطفل (النجوم والأنشطة)
  int childStars = 0;
  List<String> childActivities = [];

  // فتح صفحة Child واستقبال البيانات
  Future<void> _openChildScreen() async {
    final result = await Navigator.pushNamed(context, AppRoutes.child);

    // استقبال البيانات من صفحة الطفل
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        childStars = result['totalStars'] ?? 0;
        childActivities = List<String>.from(result['completedActivities'] ?? []);
      });
    }
  }

  // فتح صفحة Parent وإرسال البيانات
  void _openParentScreen() {
    Navigator.pushNamed(
      context,
      AppRoutes.parent,
      arguments: {
        'totalStars': childStars,
        'recentActivities': childActivities,
      },
    );
  }

  // فتح صفحة Doctor وإرسال البيانات
  void _openDoctorScreen() {
    Navigator.pushNamed(
      context,
      AppRoutes.doctor,
      arguments: {
        'totalStars': childStars,
        'recentActivities': childActivities,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              const Text(
                'Little Steps',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.titleColor,
                ),
              ),
              const SizedBox(height: 6),
              // Subtitle
              const Text(
                'Learning & Growing Together',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.subtitleColor,
                ),
              ),
              const SizedBox(height: 30),

              // Role Cards
              Expanded(
                child: Column(
                  children: [
                    // Child Card
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: GestureDetector(
                          onTap: _openChildScreen,
                          child: RoleCardWidget(role: RoleModel.roles[0]),
                        ),
                      ),
                    ),

                    // Parent Card
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: GestureDetector(
                          onTap: _openParentScreen,
                          child: RoleCardWidget(role: RoleModel.roles[1]),
                        ),
                      ),
                    ),

                    // Doctor Card
                    Expanded(
                      child: GestureDetector(
                        onTap: _openDoctorScreen,
                        child: RoleCardWidget(role: RoleModel.roles[2]),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}