import 'package:flutter/material.dart';

/// A customizable round button for consistent use across the app.
class RoundButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double width;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;

  const RoundButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color = Colors.orange,
    this.textColor = Colors.white,
    this.width = 200,
    this.height = 48,
    this.borderRadius = 24,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style:
              textStyle ??
              TextStyle(
                fontFamily: 'Metropolis',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: textColor,
              ),
        ),
      ),
    );
  }
}
