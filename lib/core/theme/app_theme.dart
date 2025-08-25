import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TeaAppTheme {
  // 🎨 Base Colors
  static const Color deepForestGreen = Color(0xFF1B4332);
  static const Color teaGreen = Color(0xFF2D5016);
  static const Color leafGreen = Color(0xFF40916C);
  static const Color mintGreen = Color(0xFF52B788);
  static const Color warmGold = Color(0xFFD4A574);
  static const Color richAmber = Color(0xFFB5651D);
  static const Color creamWhite = Color(0xFFFEFAE0);
  static const Color earthyBrown = Color(0xFF8B5A3C);
  static const Color darkBrown = Color(0xFF3C2415);

  // 🌫 Opacity Variants
  static const Color leafGreen30 = Color(0x4D40916C); // 30%
  static const Color leafGreen50 = Color(0x8040916C); // 50%
  static const Color deepForestGreen20 = Color(0x331B4332); // 20%
  static const Color deepForestGreen30 = Color(0x4D1B4332); // 30%
  static const Color mintGreen20 = Color(0x3352B788); // 20%
  static const Color leafGreen60 = Color(0x9940916C); // 60%

  // 🌈 Gradients
  static const LinearGradient primaryGradient =
      LinearGradient(colors: [deepForestGreen, leafGreen], begin: Alignment.topLeft, end: Alignment.bottomRight);

  static const LinearGradient accentGradient =
      LinearGradient(colors: [warmGold, richAmber], begin: Alignment.topCenter, end: Alignment.bottomCenter);

  static const LinearGradient backgroundGradient =
      LinearGradient(colors: [creamWhite, Color(0xFFF5F0E8)], begin: Alignment.topCenter, end: Alignment.bottomCenter);

  static const LinearGradient cardGradient =
      LinearGradient(colors: [Colors.white, Color(0xFFF8F6F0)], begin: Alignment.topLeft, end: Alignment.bottomRight);

  static const LinearGradient buttonGradient =
      LinearGradient(colors: [leafGreen, mintGreen], begin: Alignment.centerLeft, end: Alignment.centerRight);

  static const RadialGradient specialGradient = RadialGradient(
    center: Alignment.center,
    radius: 1.0,
    colors: [warmGold, richAmber, earthyBrown],
    stops: [0.0, 0.7, 1.0],
  );

  // 🌀 Common values
  static final BorderRadius defaultRadius = BorderRadius.circular(16);
  static final List<BoxShadow> defaultShadow = [
    BoxShadow(
      color: deepForestGreen20,
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  // ✍ Text styles
  static TextTheme textTheme = GoogleFonts.poppinsTextTheme().copyWith(
    displayLarge: GoogleFonts.playfairDisplay(fontSize: 32, fontWeight: FontWeight.bold, color: deepForestGreen),
    displayMedium: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.w600, color: deepForestGreen),
    headlineLarge: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600, color: deepForestGreen),
    headlineMedium: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w500, color: teaGreen),
    titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w500, color: darkBrown),
    bodyLarge: GoogleFonts.poppins(fontSize: 16, color: darkBrown),
    bodyMedium: GoogleFonts.poppins(fontSize: 14, color: darkBrown),
    labelLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
  );

  // 🌞 Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: leafGreen,
      brightness: Brightness.light,
      primary: deepForestGreen,
      secondary: warmGold,
      tertiary: mintGreen,
      surface: creamWhite,
      onPrimary: Colors.white,
      onSecondary: darkBrown,
      onSurface: darkBrown,
      outline: leafGreen50, // ✅ replaced with pre-defined
    ),
    textTheme: textTheme,

    // AppBar
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      titleTextStyle: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
      iconTheme: const IconThemeData(color: Colors.white),
    ),

    // Card
    cardTheme: CardTheme(
      elevation: 8,
      shadowColor: deepForestGreen20,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 6,
        shadowColor: deepForestGreen30,
        shape: RoundedRectangleBorder(borderRadius: defaultRadius),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: textTheme.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: leafGreen, width: 2),
        shape: RoundedRectangleBorder(borderRadius: defaultRadius),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        foregroundColor: leafGreen,
      ),
    ),

    // Input Fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.9), // stays dynamic
      border: OutlineInputBorder(borderRadius: defaultRadius, borderSide: const BorderSide(color: leafGreen50)),
      enabledBorder: OutlineInputBorder(borderRadius: defaultRadius, borderSide: const BorderSide(color: leafGreen30)),
      focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide(color: leafGreen, width: 2)),
      labelStyle: GoogleFonts.poppins(color: leafGreen),
      hintStyle: GoogleFonts.poppins(color: leafGreen60),
      prefixIconColor: leafGreen,
    ),

    // SnackBar
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: deepForestGreen,
      contentTextStyle: GoogleFonts.poppins(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 8,
    ),

    // Bottom Nav
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: creamWhite,
      selectedItemColor: deepForestGreen,
      unselectedItemColor: leafGreen60,
      selectedLabelStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
      elevation: 16,
    ),

    // FAB
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: warmGold,
      foregroundColor: darkBrown,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: defaultRadius),
    ),

    // Chips
    chipTheme: ChipThemeData(
      backgroundColor: mintGreen20,
      labelStyle: GoogleFonts.poppins(color: deepForestGreen),
      selectedColor: warmGold,
      brightness: Brightness.light,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // Divider
    dividerTheme: const DividerThemeData(color: leafGreen30, thickness: 1, space: 24),
  );
}

// ✨ Extension for gradient wrappers
extension TeaGradients on Widget {
  Widget withGradient(Gradient gradient, {BorderRadius? radius, List<BoxShadow>? shadow}) {
    return Container(
      decoration: BoxDecoration(gradient: gradient, borderRadius: radius, boxShadow: shadow),
      child: this,
    );
  }

  Widget withPrimaryGradient() => withGradient(TeaAppTheme.primaryGradient);
  Widget withAccentGradient() => withGradient(TeaAppTheme.accentGradient);
  Widget withCardGradient() =>
      withGradient(TeaAppTheme.cardGradient, radius: BorderRadius.circular(20), shadow: TeaAppTheme.defaultShadow);
}

// Custom Gradient Button
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final LinearGradient? gradient;
  final double? width;
  final double? height;

  const GradientButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.gradient,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height ?? 56,
      decoration: BoxDecoration(
        gradient: gradient ?? TeaAppTheme.buttonGradient,
        borderRadius: TeaAppTheme.defaultRadius,
        boxShadow: TeaAppTheme.defaultShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: TeaAppTheme.defaultRadius,
          onTap: onPressed,
          child: Center(child: Text(text, style: TeaAppTheme.textTheme.labelLarge)),
        ),
      ),
    );
  }
}
