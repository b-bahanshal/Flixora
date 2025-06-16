import 'package:flixora/features/movies/presentation/screen/splash_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  runApp(const Flixore());
}

class Flixore extends StatelessWidget {
  const Flixore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
