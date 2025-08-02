import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  
  const GradientButton({
    super.key, 
    required this.onPressed, 
    required this.child
  });

  @override
  Widget build(BuildContext context) => ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ).merge(
          ButtonStyle(
            overlayColor: WidgetStateProperty.all(Colors.white24),
          ),
        ),
        onPressed: onPressed,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF3B99FC), Color(0xFF7EC8FD)]),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          child: Center(child: child),
        ),
      );
}
