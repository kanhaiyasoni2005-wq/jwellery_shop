import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF1F1F1F);
  static const Color dark = Color(0xFF111111);

  // Background
  static const Color background = Color(0xFFF8F7F4);
  static const Color surface = Color(0xFFFFFFFF);

  // Accent
  static const Color gold = Color(0xFFC6A15B);
  static const Color softGold = Color(0xFFE4D2A8);

  // Text
  static const Color textPrimary = Color(0xFF171717);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textDisabled = Color(0xFF999999);

  // Border
  static const Color border = Color(0xFFE5E2DC);

  // Category
  static const Color teal = Color(0xFF20B8AA);
  static const Color slate = Color(0xFF667482);
  static const Color pink = Color(0xFFC51D83);
  static const Color wine = Color(0xFF8E285D);
}
// | Color                     | Hex       | Kahan use karna hai                    |
// | ------------------------- | --------- | -------------------------------------- |
// | 🖤 **Primary / Charcoal** | `#1F1F1F` | AppBar, Bottom Nav, main buttons       |
// | 🖤 **Dark Black**         | `#111111` | Hero banner ka dark overlay/background |
// | 🤍 **Background**         | `#F8F7F4` | Puri screen ka main background         |
// | ⚪ **Surface / White**     | `#FFFFFF` | Cards, search box, dialogs             |
// | 🟡 **Gold**               | `#C6A15B` | Active icons, favorite, premium accent |
// | 🟨 **Soft Gold**          | `#E4D2A8` | Subtle border, badge background        |
// | 🩶 **Primary Text**       | `#171717` | Heading, product name, important text  |
// | 🩶 **Secondary Text**     | `#666666` | Description, hint, category text       |
// | 🩶 **Disabled**           | `#999999` | Disabled icons/text                    |
// | ⬜ **Border**              | `#E5E2DC` | Card border, input border, divider     |
