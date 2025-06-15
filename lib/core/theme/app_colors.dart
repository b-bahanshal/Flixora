import 'package:flutter/material.dart';

class AppColors {
  // ========== LIGHT THEME COLORS ==========
  static const Color kPrimaryColor = Color(0xFFF7D873); // أصفر ذهبي قوي

  // اللون الثانوي (أخضر زيتوني مع تدرج)
  static const Color secondaryColor = Color(0xFFFFF1B3);
  static const Color fillColor = Color(0x1A0066FF); // أزرق شفاف

  static const Color titleColor = Color(0xFFFFFFFF); // أبيض للعناوين
  static const Color bodyTextColor = Color(
    0xFFE0E0E0,
  ); // رمادي فاتح للنص الأساسي
  static const Color secondaryTextColor = Color(
    0xFFA0A0A0,
  ); // رمادي للنص الثانوي

  static const Color outlineColor = Color(0xFFC4C4C4); // رمادي للحدود
  static const Color whiteColor = Color(0xFFFFFFFF); // أبيض خالص
  static const Color formBackgroundColor = Color(0xFF1A1A1A); // خلفية داكنة
  static const Color background = Color(0xFF121212); // خلفية أغمق

  static Color active = Colors.blueAccent.withOpacity(0.7); // لون التفاعل

  // ========== DARK THEME COLORS ==========
  static const Color kPrimaryColordark = Color(0xFF0066FF);
  static const Color secondaryColordark = Color(0xFF00FF99);
  static const Color fillColordark = Color(0x1A0066FF);

  static const Color titleColordark = Color(0xFFFFFFFF);
  static const Color bodyTextColordark = Color(0xFFE0E0E0);
  static const Color secondaryTextColordark = Color(0xFFA0A0A0);

  static const Color outlineColordark = Color(0xFF444444);
  static const Color whiteColordark = Color(0xFFFFFFFF);
  static const Color formBackgroundColordark = Color(
    0xFF0A0A0A,
  ); // أغمق من الوضع النهاري
  static Color activedark = Colors.blueAccent.withOpacity(0.9);
}
