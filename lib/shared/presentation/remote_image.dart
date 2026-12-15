import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Imagen del backend con icono de respaldo si no hay URL o falla.
class RemoteImage extends StatelessWidget {
  const RemoteImage(
    this.url, {
    super.key,
    this.size = 48,
    this.icon = Icons.image_outlined,
    this.circle = false,
  });

  final String? url;
  final double size;
  final IconData icon;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Icon(icon, size: size * 0.6),
    );
    final image = SizedBox.square(
      dimension: size,
      child: (url ?? '').startsWith('http')
          ? CachedNetworkImage(
              imageUrl: url!,
              fit: circle ? BoxFit.cover : BoxFit.contain,
              placeholder: (_, _) => placeholder,
              errorWidget: (_, _, _) => placeholder,
            )
          : placeholder,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(circle ? size : 8),
      child: image,
    );
  }
}
