import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  final ThemeData baseTheme = ThemeData(brightness: Brightness.light);

  static final lightTheme = ThemeData(
    primarySwatch: Colors.amber,
    scaffoldBackgroundColor: Colors.white,
    textTheme: GoogleFonts.anuphanTextTheme(),
    appBarTheme: AppBarTheme(backgroundColor: Colors.amber, foregroundColor: Colors.black),
  );
}
