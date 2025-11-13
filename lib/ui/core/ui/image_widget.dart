import 'package:flutter/material.dart';

class DigimonImage extends StatelessWidget {
  final String imageUrl;
  final double size;
  final double? borderRadius;
  final double? height;
  final double? width;

  const DigimonImage({
    super.key,
    required this.imageUrl,
    this.size = 125,
    this.width,
    this.height,
    this.borderRadius,
  });
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: Image.asset(
        imageUrl,
        width: width ?? size,
        height: height ?? size,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Container(
          width: width ?? size,
          height: height ?? size,
          color: Colors.grey[300],
          child: const Icon(Icons.broken_image),
        ),
      ),
    );
  }
}
