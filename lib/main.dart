import 'package:flutter/material.dart';
import 'package:kaamchor/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KaamChor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color.fromRGBO(80, 88, 108, 0),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            color: Color.fromRGBO(220, 226, 240, 0),
          ),
        ),
        useMaterial3: true,
      ),
      initialRoute: "/startPage",
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
