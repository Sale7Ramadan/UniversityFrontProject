import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blueGrey,
        background: const Color(0xfff6f7fb),
      ),

      scaffoldBackgroundColor: const Color(0xfff6f7fb),

      // 🔥 هون الإضافة المهمة
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xff1e293b), // كحلي احترافي
        foregroundColor: Colors.white, // لون النص والأيقونات
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
