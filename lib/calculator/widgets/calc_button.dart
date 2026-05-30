import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget{
  final String label;
  final VoidCallback? onPressed;
  final Color? background;
  final Color? foreground;
  final int flex;
  final double height;

  const CalcButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background,
    this.foreground,
    this.flex = 1,
    this.height = 64
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Expanded(
      flex: flex,
      child: SizedBox(
        height: height,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: background ?? cs.surface,
            foregroundColor: foreground ?? Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)
            )
          ),
          child: Text(label)
        )
      )
    );
  }
}