import 'package:flutter/material.dart';

/// Application color tokens and type colors.
abstract final class AppColors {
  static const Color seedLight = Color(0xFFC62828);
  static const Color seedDark = Color(0xFFEF5350);
  static const Color surfaceTintLight = Color(0xFFFFF8F6);
  static const Color surfaceTintDark = Color(0xFF1A1212);

  static const Map<String, Color> typeColors = {
    'normal': Color(0xFFA8A878),
    'fire': Color(0xFFF08030),
    'water': Color(0xFF6890F0),
    'electric': Color(0xFFF8D030),
    'grass': Color(0xFF78C850),
    'ice': Color(0xFF98D8D8),
    'fighting': Color(0xFFC03028),
    'poison': Color(0xFFA040A0),
    'ground': Color(0xFFE0C068),
    'flying': Color(0xFFA890F0),
    'psychic': Color(0xFFF85888),
    'bug': Color(0xFFA8B820),
    'rock': Color(0xFFB8A038),
    'ghost': Color(0xFF705898),
    'dragon': Color(0xFF7038F8),
    'dark': Color(0xFF705848),
    'steel': Color(0xFFB8B8D0),
    'fairy': Color(0xFFEE99AC),
  };

  static Color typeColor(String type) =>
      typeColors[type.toLowerCase()] ?? const Color(0xFF68A090);

  static Color onTypeColor(String type) {
    final color = typeColor(type);
    return color.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
  }
}
