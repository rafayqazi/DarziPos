import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const primary = Color(0xFF0F5132);
  static const primarySoft = Color(0xFFE8F3EE);
  static const accent = Color(0xFFD97706);
  static const canvas = Color(0xFFF8FAF9);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE5E7EB);
  static const danger = Color(0xFFDC2626);

  static const status = <String, Color>{
    'pending': Color(0xFF64748B),
    'cutting': Color(0xFF2563EB),
    'stitching': Color(0xFF7C3AED),
    'trial': Color(0xFFD97706),
    'ready': Color(0xFF16A34A),
    'alteration': Color(0xFFDC2626),
    'delivered': Color(0xFF0D9488),
    'cancelled': Color(0xFF9CA3AF),
  };
}
