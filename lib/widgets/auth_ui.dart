import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AuthBackground extends StatelessWidget {
  final Widget child;
  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.bg1, AppTheme.bg2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          const _Bubble(offset: Offset(-40, -40), size: 160, opacity: 0.25),
          const _Bubble(offset: Offset(260, 30), size: 120, opacity: 0.22),
          const _Bubble(offset: Offset(230, 180), size: 90, opacity: 0.20),
          const _Bubble(offset: Offset(-10, 260), size: 140, opacity: 0.18),
          const _Bubble(offset: Offset(260, 520), size: 130, opacity: 0.18),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final Offset offset;
  final double size;
  final double opacity;
  const _Bubble({required this.offset, required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: offset.dx,
      top: offset.dy,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(opacity),
              Colors.white.withOpacity(opacity * 0.25),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}

class GlassTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  const GlassTopBar({super.key, required this.title, this.onBack});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            if (onBack != null)
              InkWell(
                onTap: onBack,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.chevron_left_rounded, color: Colors.white),
                      SizedBox(width: 2),
                      Text('Back', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              )
            else
              const SizedBox(width: 8),
            const Spacer(),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            const Spacer(),
            const SizedBox(width: 76),
          ],
        ),
      ),
    );
  }
}

class AuthSheet extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const AuthSheet({super.key, required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(26),
            topRight: Radius.circular(26),
          ),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 22, offset: Offset(0, -6))],
        ),
        child: child,
      ),
    );
  }
}

class SegmentedTabs extends StatelessWidget {
  final String left;
  final String right;
  final bool leftSelected;
  final VoidCallback onLeft;
  final VoidCallback onRight;

  const SegmentedTabs({
    super.key,
    required this.left,
    required this.right,
    required this.leftSelected,
    required this.onLeft,
    required this.onRight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(child: _TabButton(text: left, selected: leftSelected, onTap: onLeft)),
          Expanded(child: _TabButton(text: right, selected: !leftSelected, onTap: onRight)),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;
  const _TabButton({required this.text, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          boxShadow: selected
              ? const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))]
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: selected ? AppTheme.primary : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }
}

class PrimaryBtn extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  const PrimaryBtn({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        child: Text(text),
      ),
    );
  }
}

class SoftDividerText extends StatelessWidget {
  final String text;
  const SoftDividerText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: const Color(0xFFE2E8F0))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(text, style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w700)),
        ),
        Expanded(child: Container(height: 1, color: const Color(0xFFE2E8F0))),
      ],
    );
  }
}
