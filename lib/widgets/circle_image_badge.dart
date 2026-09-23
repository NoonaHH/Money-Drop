import 'package:flutter/material.dart';

class CircleImageBadge extends StatelessWidget {
  const CircleImageBadge({
    super.key,
    required this.imageAsset,
    required this.size,
    required this.borderColor,
    this.duration = const Duration(milliseconds: 150),
  });

  final String imageAsset;
  final double size;
  final Color borderColor;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: .5),
            offset: const Offset(2, 3),
            blurRadius: 2,
          ),
        ],
      ),
      padding: EdgeInsets.all(size * .15),
      child: Center(child: Image.asset(imageAsset)),
    );
  }
}
