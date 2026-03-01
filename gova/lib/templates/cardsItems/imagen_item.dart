import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ImagenItem extends StatelessWidget {
  final String imagenUrl;
  final double width;

  const ImagenItem({
    super.key,
    required this.imagenUrl,
    this.width = 160,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: AspectRatio(
        aspectRatio: 1.2,
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
          child: CachedNetworkImage(
            imageUrl: imagenUrl,
            fit: BoxFit.cover,
            placeholder: (_, __) =>
            const Center(child: CircularProgressIndicator()),
            errorWidget: (_, __, ___) =>
            const Icon(Icons.image_not_supported_outlined),
          ),
        ),
      ),
    );
  }
}


