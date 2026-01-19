// lib/widgets/linked_text_row.dart
import 'package:flutter/material.dart';

class CustomLinkedText extends StatelessWidget {
  final String normalText;
  final String linkText;
  final VoidCallback onTap;
  final bool isHovered;
  final ValueChanged<bool> onHoverChange;
  final Color linkColor;

  const CustomLinkedText({
    super.key,
    required this.normalText,
    required this.linkText,
    required this.onTap,
    required this.isHovered,
    required this.onHoverChange,
    this.linkColor = const Color(0xFF004DE5), TextStyle? linkStyle, TextStyle? normalStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(normalText),

        const SizedBox(width: 10),

        MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => onHoverChange(true),
          onExit: (_) => onHoverChange(false),
          child: GestureDetector(
            onTap: onTap,
            child: Text(
              linkText,
              style: TextStyle(
                color: linkColor,
                decoration: isHovered ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
