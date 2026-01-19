import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color hoverBackgroundColor;
  final Color textColor;
  final Color hoverTextColor;
  final Color borderColor;
  final double buttonWidth;
  final double buttonHeight;

  const CustomButton({
    super.key,
    required this.text,
    required this.textStyle,
    required this.onPressed,
    required this.backgroundColor,
    required this.hoverBackgroundColor,
    required this.textColor,
    required this.hoverTextColor,
    required this.borderColor,
    required this.buttonWidth,
    required this.buttonHeight,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: SizedBox(
        width: buttonWidth,
        height: buttonHeight,
        child: OutlinedButton(
          onPressed: onPressed,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (states) => states.contains(WidgetState.hovered)
                  ? hoverBackgroundColor
                  : backgroundColor,
            ),
            foregroundColor: WidgetStateProperty.resolveWith<Color>(
                  (states) => states.contains(WidgetState.hovered)
                  ? hoverTextColor
                  : textColor,
            ),
            side: WidgetStateProperty.all(
              BorderSide(color: borderColor, width: 1),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            ),
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            textStyle: WidgetStateProperty.all(textStyle),
          ),
          child: Text(text),
        ),
      ),
    );
  }
}
