import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_routes.dart';

class RoleModel {
  final String title;
  final IconData icon;
  final Color startColor;
  final Color endColor;
  final Color pressedColor;
  final String routeName;

  const RoleModel({
    required this.title,
    required this.icon,
    required this.startColor,
    required this.endColor,
    required this.pressedColor,
    required this.routeName,
  });

  static const List<RoleModel> roles = [
    RoleModel(
      title: 'Child',
      icon: Icons.child_friendly,
      startColor: AppColors.childStart,
      endColor: AppColors.childEnd,
      pressedColor: Color(0xFFF97316),
      routeName: AppRoutes.child,
    ),
    RoleModel(
      title: 'Parent',
      icon: Icons.people,
      startColor: AppColors.parentStart,
      endColor: AppColors.parentEnd,
      pressedColor: Color(0xFF9333EA),
      routeName: AppRoutes.parent,
    ),
    RoleModel(
      title: 'Doctor',
      icon: Icons.local_hospital,
      startColor: AppColors.doctorStart,
      endColor: AppColors.doctorEnd,
      pressedColor: Color(0xFF0891B2),
      routeName: AppRoutes.doctor,
    ),
  ];
}
