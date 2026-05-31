import 'package:flutter/material.dart';
import '../../../model/role_model.dart';
import '../../../core/app_colors.dart';

class RoleCardWidget extends StatefulWidget {
  final RoleModel role;
  final VoidCallback? onTap;

  const RoleCardWidget({
    super.key,
    required this.role,
    this.onTap,
  });

  @override
  State<RoleCardWidget> createState() => _RoleCardWidgetState();
}

class _RoleCardWidgetState extends State<RoleCardWidget> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 150));
        if (mounted) setState(() => _pressed = false);

        if (widget.onTap != null) {
          widget.onTap!();
        } else {
          Navigator.pushNamed(context, widget.role.routeName);
        }
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: _pressed
              ? LinearGradient(
            colors: [widget.role.pressedColor, widget.role.pressedColor],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )
              : LinearGradient(
            colors: [widget.role.startColor, widget.role.endColor],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: (_pressed ? widget.role.pressedColor : widget.role.startColor)
                  .withOpacity(0.4),
              blurRadius: _pressed ? 6 : 12,
              offset: _pressed ? const Offset(0, 2) : const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: AppColors.whiteColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  widget.role.icon,
                  size: 36,
                  color: _pressed ? widget.role.pressedColor : widget.role.startColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.role.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
