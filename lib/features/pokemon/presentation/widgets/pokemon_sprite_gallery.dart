import 'package:flutter/material.dart';

import '../../domain/entities/pokemon.dart';
import 'pokemon_image.dart';

class PokemonSpriteGallery extends StatefulWidget {
  const PokemonSpriteGallery({
    super.key,
    required this.sprites,
    required this.fallbackId,
  });

  final PokemonSprites sprites;
  final int fallbackId;

  @override
  State<PokemonSpriteGallery> createState() => _PokemonSpriteGalleryState();
}

class _PokemonSpriteGalleryState extends State<PokemonSpriteGallery> {
  bool _shiny = false;

  @override
  Widget build(BuildContext context) {
    final sprites = widget.sprites;
    final entries = <_SpriteEntry>[
      _SpriteEntry(
        label: 'Front',
        url: _shiny
            ? (sprites.frontShiny ?? sprites.officialArtworkShiny)
            : (sprites.frontDefault ?? sprites.officialArtwork),
      ),
      _SpriteEntry(
        label: 'Back',
        url: _shiny ? sprites.backShiny : sprites.backDefault,
      ),
      if (sprites.frontFemale != null || sprites.frontShinyFemale != null)
        _SpriteEntry(
          label: 'Female front',
          url: _shiny ? sprites.frontShinyFemale : sprites.frontFemale,
        ),
      if (sprites.backFemale != null || sprites.backShinyFemale != null)
        _SpriteEntry(
          label: 'Female back',
          url: _shiny ? sprites.backShinyFemale : sprites.backFemale,
        ),
      _SpriteEntry(
        label: 'Official',
        url: _shiny
            ? (sprites.officialArtworkShiny ?? sprites.frontShiny)
            : (sprites.officialArtwork ?? sprites.frontDefault),
      ),
    ].where((e) => e.url != null && e.url!.isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Normal')),
            ButtonSegment(value: true, label: Text('Shiny')),
          ],
          selected: {_shiny},
          onSelectionChanged: (value) {
            setState(() => _shiny = value.first);
          },
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          child: Wrap(
            key: ValueKey(_shiny),
            spacing: 12,
            runSpacing: 12,
            children: entries
                .map(
                  (e) => Column(
                    children: [
                      PokemonImage(imageUrl: e.url!, size: 96),
                      const SizedBox(height: 4),
                      Text(e.label),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _SpriteEntry {
  const _SpriteEntry({required this.label, required this.url});

  final String label;
  final String? url;
}

/// Shiny toggle for the main detail artwork.
class ShinyArtworkToggle extends StatefulWidget {
  const ShinyArtworkToggle({
    super.key,
    required this.normalUrl,
    required this.shinyUrl,
    required this.heroTag,
  });

  final String normalUrl;
  final String shinyUrl;
  final Object heroTag;

  @override
  State<ShinyArtworkToggle> createState() => _ShinyArtworkToggleState();
}

class _ShinyArtworkToggleState extends State<ShinyArtworkToggle> {
  bool shiny = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Normal')),
            ButtonSegment(value: true, label: Text('Shiny')),
          ],
          selected: {shiny},
          onSelectionChanged: (v) => setState(() => shiny = v.first),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: animation, child: child),
          ),
          child: PokemonImage(
            key: ValueKey(shiny),
            imageUrl: shiny ? widget.shinyUrl : widget.normalUrl,
            heroTag: widget.heroTag,
            size: 220,
          ),
        ),
      ],
    );
  }
}
