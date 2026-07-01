import 'dart:io';

import 'package:flutter/material.dart';

class ItemImage extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ItemImage({
    super.key,
    required this.imagePath,
    this.width = 100,
    this.height = 100,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(18),
      child: Container(
        width: width,
        height: height,
        color: Colors.grey.shade900,
        child: imagePath.isEmpty
            ? const Center(
                child: Icon(
                  Icons.image_outlined,
                  size: 45,
                  color: Colors.white70,
                ),
              )
            : File(imagePath).existsSync()
                ? Image.file(
                    File(imagePath),
                    fit: BoxFit.cover,
                  )
                : const Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      size: 45,
                      color: Colors.redAccent,
                    ),
                  ),
      ),
    );
  }
}