import 'package:flutter/material.dart';

// Umumiy o'lchamlarni saqlash uchun o'zgarmaslar
const double _baseFontSize = 14.0;
const double _titleSize = 20.0;
const double _headlineSize = 28.0;

// Tipografik shkalani yaratuvchi funksiya
TextTheme buildTextTheme(TextTheme base) {
  return base.copyWith(
    // Katta sarlavha ("Friday, 29 April" uchun)
    headlineMedium: base.headlineMedium!.copyWith(
      fontFamily: 'Roboto', // Android standart shrifti
      fontSize: _headlineSize,
      fontWeight: FontWeight.w800, // Juda qalin
      color: Colors.black,
    ),
    // Quyi sarlavha/Bo'lim sarlavhasi ("Enveloping lounge chairs..." uchun)
    titleLarge: base.titleLarge!.copyWith(
      fontFamily: 'Roboto',
      fontSize: _titleSize,
      fontWeight: FontWeight.w700, // Qalin
      color: Colors.black,
    ),
    // Asosiy matn ("Italian brand Asper has presented..." uchun)
    bodyMedium: base.bodyMedium!.copyWith(
      fontFamily: 'Roboto',
      fontSize: _baseFontSize,
      fontWeight: FontWeight.w400, // Oddiy
      color: Colors.black54, // Kichik kulrang tus
      height: 1.5, // Qatorlar orasidagi masofa
    ),
    // Kichik ma'lumot/Izoh ("2 min read - Designership" uchun)
    labelSmall: base.labelSmall!.copyWith(
      fontFamily: 'Roboto',
      fontSize: 12.0,
      fontWeight: FontWeight.w600, // Yarim qalin
      color: Colors.grey[600],
    ),
  );
}