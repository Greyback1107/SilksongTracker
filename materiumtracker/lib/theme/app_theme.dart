import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData dark = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: const Color(0xFF1c1c1c),
    cardColor: const Color(0xFF2a2a2a),
    textTheme: ThemeData.dark().textTheme.apply(
      fontFamily: 'serif',
    ),
  );
}
