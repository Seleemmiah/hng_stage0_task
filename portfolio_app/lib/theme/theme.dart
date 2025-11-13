import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// --- Light Theme ---
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.grey[600],
  scaffoldBackgroundColor: Colors.grey[100],
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[900],
    foregroundColor: Colors.white,
    elevation: 0, // Flat app bar
    titleTextStyle: GoogleFonts.montserrat(
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
  ),
  cardTheme: CardTheme(
    color: Colors.grey,
    elevation: 2,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  textTheme: TextTheme(
    headlineMedium: GoogleFonts.montserrat(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    bodyMedium: GoogleFonts.montserrat(
      color: Colors.black54,
      fontSize: 10,
      height: 1.5, // Better line spacing
    ),
    labelLarge: GoogleFonts.montserrat(
      color: Colors.black87,
      fontSize: 10,
      fontWeight: FontWeight.w600,
    ),
  ),
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.grey)
      .copyWith(secondary: Colors.grey.shade900),
);

// --- Dark Theme ---
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.grey[400],
  scaffoldBackgroundColor: Colors.grey[900],
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[850],
    foregroundColor: Colors.white,
    elevation: 0,
    titleTextStyle: GoogleFonts.montserrat(
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
  ),
  cardTheme: CardTheme(
    color: Colors.grey[900],
    elevation: 4,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  textTheme: TextTheme(
    headlineMedium: GoogleFonts.montserrat(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 15,
    ),
    bodyMedium: GoogleFonts.montserrat(
      color: Colors.white70,
      fontSize: 10,
      height: 1.5,
    ),
    labelLarge: GoogleFonts.montserrat(
      color: Colors.white,
      fontSize: 10,
      fontWeight: FontWeight.w600,
    ),
  ),
  colorScheme: ColorScheme.fromSwatch(
          brightness: Brightness.dark, primarySwatch: Colors.grey)
      .copyWith(secondary: Colors.grey[900]),
);
