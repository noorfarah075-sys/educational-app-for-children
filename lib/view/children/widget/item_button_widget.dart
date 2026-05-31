import 'package:flutter/material.dart';

class ItemButtonWidget extends StatefulWidget {
  final String title;
  final String emoji;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const ItemButtonWidget({
    super.key,
    required this.title,
    required this.emoji,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<ItemButtonWidget> createState() => _ItemButtonWidgetState();
}

class _ItemButtonWidgetState extends State<ItemButtonWidget> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 150));
        if (mounted) {
          setState(() => _pressed = false);
          widget.onTap();
        }
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: _pressed
                ? [
              widget.gradientColors[0].withOpacity(0.75),
              widget.gradientColors[1].withOpacity(0.75)
            ]
                : widget.gradientColors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.gradientColors[0].withOpacity(0.4),
              blurRadius: _pressed ? 6 : 12,
              offset: _pressed ? const Offset(0, 2) : const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 50)),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}