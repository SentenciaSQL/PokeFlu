import 'package:flutter/material.dart';

/// Formats a Pokédex number as #0001.
String formatPokedexNumber(int id) => '#${id.toString().padLeft(4, '0')}';

/// Capitalizes the first letter of each word.
String capitalizeWords(String value) {
  if (value.isEmpty) return value;
  return value
      .split(RegExp(r'[\s_-]+'))
      .where((part) => part.isNotEmpty)
      .map((part) => part[0].toUpperCase() + part.substring(1).toLowerCase())
      .join(' ');
}

/// Extracts a numeric ID from a PokeAPI resource URL.
int? extractIdFromUrl(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return null;
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  if (segments.isEmpty) return null;
  return int.tryParse(segments.last);
}

/// Converts hectograms to kilograms display string.
String formatWeight(int hectograms) => '${(hectograms / 10).toStringAsFixed(1)} kg';

/// Converts decimetres to metres display string.
String formatHeight(int decimetres) => '${(decimetres / 10).toStringAsFixed(1)} m';

/// Gender rate from species (-1 = genderless, 0-8 = female eighths).
String formatGenderRate(int genderRate) {
  if (genderRate < 0) return 'Genderless';
  final female = (genderRate / 8) * 100;
  final male = 100 - female;
  return '♂ ${male.toStringAsFixed(1)}% · ♀ ${female.toStringAsFixed(1)}%';
}

/// Responsive grid column count based on width.
int pokemonGridColumns(double width) {
  if (width >= 1200) return 6;
  if (width >= 900) return 4;
  if (width >= 600) return 3;
  return 2;
}

/// Debounce helper for search input.
class Debouncer {
  Debouncer({this.delay = const Duration(milliseconds: 400)});

  final Duration delay;
  VoidCallback? _action;
  int _token = 0;

  void run(VoidCallback action) {
    _action = action;
    final current = ++_token;
    Future<void>.delayed(delay, () {
      if (current == _token) {
        _action?.call();
      }
    });
  }

  void dispose() {
    _token++;
    _action = null;
  }
}
