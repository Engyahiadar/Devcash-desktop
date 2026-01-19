import 'package:flutter/material.dart';

class CustomNavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final Color activeColor;
  final VoidCallback? onTap;

  const CustomNavItem({
    super.key,
    required this.icon,
    required this.title,
    required this.isActive,
    required this.activeColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hoverNotifier = ValueNotifier<bool>(false);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => hoverNotifier.value = true,
      onExit: (_) => hoverNotifier.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: hoverNotifier,
        builder: (context, isHovered, _) {
          final color = isActive ? activeColor : isHovered ? Colors.white : Colors.white70;

          return InkWell(
            onTap: onTap,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: color, size: isActive ? 26 : 24),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: TextStyle(color: color, fontSize: 14, fontWeight: isActive ? FontWeight.w600 : FontWeight.normal),
                  ),
                  if (isActive)
                    AnimatedContainer(duration: const Duration(milliseconds: 200), margin: const EdgeInsets.only(top: 4), height: 2, width: 20, color: activeColor,),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
