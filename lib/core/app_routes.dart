import 'package:flutter/material.dart';
import '../view/home/screen/home_screen.dart' hide DoctorScreen;
import '../view/children/screen/child_screen.dart';
import '../view/parent/screen/parent_screen.dart';
import '../view/doctor/screen/doctor_screen.dart';
import '../view/children/screen/match_colors_screen.dart';
import '../view/children/screen/find_shapes_screen.dart';
import '../view/children/screen/count_items_screen.dart';
import '../view/children/screen/brushing_teeth_screen.dart';
import '../view/children/screen/washing_hands_screen.dart';
import '../view/children/screen/going_to_bed_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String child = '/child';
  static const String parent = '/parent';
  static const String doctor = '/doctor';
  static const String matchColors = '/match-colors';
  static const String findShapes = '/find-shapes';
  static const String countItems = '/count-items';
  static const String brushingTeeth = '/brushing-teeth';
  static const String washingHands = '/washing-hands';
  static const String goingToBed = '/going-to-bed';

  static Route<dynamic>? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case child:
        return MaterialPageRoute(
          builder: (_) => const ChildScreen(),
        );

      case parent:
        final args = settings.arguments;
        if (args is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => ParentDashboardScreen(
              totalStars: args['totalStars'] ?? 0,
              recentActivities: List<String>.from(args['recentActivities'] ?? []),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const ParentDashboardScreen(
            totalStars: 0,
            recentActivities: [],
          ),
        );

      case doctor:
        final args = settings.arguments;
        if (args is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => DoctorScreen(
              totalStars: args['totalStars'] ?? 0,
              recentActivities: List<String>.from(args['recentActivities'] ?? []),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const DoctorScreen(
            totalStars: 0,
            recentActivities: [],
          ),
        );

      case matchColors:
        return MaterialPageRoute(
          builder: (_) => const MatchColorsScreen(),
        );

      case findShapes:
        return MaterialPageRoute(
          builder: (_) => const FindShapesScreen(),
        );

      case countItems:
        return MaterialPageRoute(
          builder: (_) => const CountItemsScreen(),
        );

      case brushingTeeth:
        return MaterialPageRoute(
          builder: (_) => const BrushingTeethScreen(),
        );

      case washingHands:
        return MaterialPageRoute(
          builder: (_) => const WashingHandsScreen(),
        );

      case goingToBed:
        return MaterialPageRoute(
          builder: (_) => const GoingToBedScreen(),
        );

      default:
        return null;
    }
  }
}
