import 'package:expenses_tracker/widgets/expenses_list/expenses.dart';
import 'package:flutter/material.dart';

var kColorscheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 25, 241, 97),
);

var kDarkColorscheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 3, 109, 17),
);

void main() {
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: kDarkColorscheme,
        cardTheme: const CardThemeData().copyWith(
          color: kDarkColorscheme.secondaryContainer,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kDarkColorscheme.primaryContainer,
            foregroundColor: kDarkColorscheme.onPrimaryContainer,
          ),
        ),
      ),
      theme: ThemeData(
        colorScheme: kColorscheme,
        appBarTheme: const AppBarTheme().copyWith(
          backgroundColor: kColorscheme.primaryContainer,
          foregroundColor: kColorscheme.onPrimaryContainer,
        ),
        cardTheme: const CardThemeData().copyWith(
          color: kColorscheme.secondaryContainer,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorscheme.primaryContainer,
          ),
        ),
        textTheme: ThemeData().textTheme.copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: kColorscheme.secondaryContainer,
            fontSize: 16,
          ),
        ),
      ),

      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      home: Expenses(),
    ),
  );
}
