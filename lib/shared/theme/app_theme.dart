import 'package:flutter/material.dart';

final appTheme = AppTheme();

class AppTheme {
  const AppTheme();

  // =========================
  // COLORES BASE
  // =========================
  static const Color colorSeed = Color(0xFF01B1C0);
  static const Color colorBlack = Color(0xFF000000);
  static const Color colorSubtle1 = Color(0xFF61646B);
  static const Color colorSubtle2 = Color(0xFFAFB1B6);
  static const Color colorBackground = Color(0xFFEFEFF0);
  static const Color colorPrimarySubtle = Color(0xFFE3E3E3);
  static const Color colorWhite = Colors.white;

  static const String fontFamily = 'SF-Pro';

  // =========================
  // TIPOGRAFÍA
  // =========================
  static const TextTheme _baseTextTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 64, fontWeight: FontWeight.w700),
    displayMedium: TextStyle(fontSize: 48, fontWeight: FontWeight.w700),
    displaySmall: TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    labelMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
  );

  ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colorSeed,
      brightness: Brightness.light,
      surface: colorWhite,
    );

    final textTheme = _baseTextTheme.apply(
      fontFamily: fontFamily,
      bodyColor: colorBlack,
      displayColor: colorBlack,
    );

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: colorSubtle2),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme.copyWith(
        primary: colorSeed,
        onPrimary: colorWhite,
        surface: colorWhite,
        onSurface: colorBlack,
        surfaceContainerHighest: colorPrimarySubtle,
        outline: colorSubtle2,
        outlineVariant: colorPrimarySubtle,
      ),
      scaffoldBackgroundColor: colorWhite,
      canvasColor: colorWhite,
      textTheme: textTheme,

      // APP BAR
      appBarTheme: AppBarTheme(
        backgroundColor: colorSeed,
        foregroundColor: colorWhite,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colorWhite,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: colorWhite),
      ),

      // INPUTS
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorWhite,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        hintStyle: textTheme.labelMedium?.copyWith(color: colorSubtle2),
        labelStyle: textTheme.labelMedium?.copyWith(
          color: colorSubtle1,
          fontWeight: FontWeight.w300,
          fontStyle: FontStyle.italic,
        ),
        prefixIconColor: colorSubtle2,
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: const BorderSide(
            color: colorSeed,
            width: 1.4,
          ),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(
            color: colorScheme.error,
            width: 1.2,
          ),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(
            color: colorScheme.error,
            width: 1.4,
          ),
        ),
      ),

      // FILLED BUTTON
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(colorWhite),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorPrimarySubtle;
            }
            return colorSeed;
          }),
          textStyle: WidgetStatePropertyAll(
            textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: fontFamily,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          ),
          alignment: Alignment.center,
        ),
      ),

      // ELEVATED BUTTON
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(colorWhite),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorPrimarySubtle;
            }
            return colorSeed;
          }),
          textStyle: WidgetStatePropertyAll(
            textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: fontFamily,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
          alignment: Alignment.center,
          iconSize: const WidgetStatePropertyAll(20),
          elevation: const WidgetStatePropertyAll(0),
        ),
      ),

      // TEXT BUTTON
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(colorBlack),
          textStyle: WidgetStatePropertyAll(
            textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.w600,
              fontFamily: fontFamily,
            ),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 0),
          ),
        ),
      ),

      // ICON BUTTON
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(colorWhite),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorPrimarySubtle;
            }
            return colorSeed;
          }),
          iconColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorSeed;
            }
            return colorWhite;
          }),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          padding: const WidgetStatePropertyAll(EdgeInsets.all(16)),
          alignment: Alignment.center,
        ),
      ),

      // RADIO
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colorSubtle2;
          }
          if (states.contains(WidgetState.selected)) {
            return colorSeed;
          }
          return colorPrimarySubtle;
        }),
      ),

      // SWITCH
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colorPrimarySubtle;
          }
          if (states.contains(WidgetState.selected)) {
            return colorSeed;
          }
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorSeed.withValues(alpha: 0.4);
          }
          return colorPrimarySubtle;
        }),
        overlayColor: const WidgetStatePropertyAll(colorWhite),
      ),

      // SLIDER
      sliderTheme: const SliderThemeData(
        activeTrackColor: colorBlack,
        inactiveTrackColor: colorPrimarySubtle,
        thumbColor: colorWhite,
        trackHeight: 12,
        disabledInactiveTrackColor: colorBlack,
      ),

      // TAB BAR
      tabBarTheme: TabBarThemeData(
        labelColor: colorBlack,
        unselectedLabelColor: colorSubtle1,
        labelStyle: textTheme.bodyMedium,
        unselectedLabelStyle: textTheme.bodyMedium,
        indicatorColor: colorBlack,
        indicatorSize: TabBarIndicatorSize.tab,
        tabAlignment: TabAlignment.fill,
      ),

      // DROPDOWN MENU
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: textTheme.labelSmall,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colorWhite,
          border: inputBorder,
          enabledBorder: inputBorder,
          focusedBorder: inputBorder.copyWith(
            borderSide: const BorderSide(color: colorSeed, width: 1.4),
          ),
        ),
      ),

      // CARD
      cardTheme: CardThemeData(
        color: colorWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // DIVIDER
      dividerTheme: const DividerThemeData(
        color: colorPrimarySubtle,
        thickness: 1,
      ),
    );
  }
}
