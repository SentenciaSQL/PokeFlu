import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PokemonImage extends StatelessWidget {
  const PokemonImage({
    super.key,
    required this.imageUrl,
    this.size = 96,
    this.heroTag,
    this.fit = BoxFit.contain,
  });

  final String imageUrl;
  final double size;
  final Object? heroTag;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final image = CachedNetworkImage(
      imageUrl: imageUrl,
      width: size,
      height: size,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (context, url) => SizedBox(
        width: size,
        height: size,
        child: const Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      errorWidget: (context, url, error) => SizedBox(
        width: size,
        height: size,
        child: Icon(
          Icons.catching_pokemon,
          size: size * 0.45,
          color: Theme.of(context).colorScheme.outline,
        ),
      ),
    );

    if (heroTag == null) return image;
    return Hero(tag: heroTag!, child: image);
  }
}
