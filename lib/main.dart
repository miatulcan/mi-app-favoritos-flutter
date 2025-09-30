import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ItemsProvider(),
      child: MaterialApp(
        title: 'Mi App de Favoritos',
        theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Serif', // Fuente más elegante
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        ),
      ),
        home: const HomePage(),
      ),
    );
  }
}