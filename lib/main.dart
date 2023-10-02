import 'package:flutter/material.dart';
import 'package:kaamchor/selectionPage.dart';
import 'package:kaamchor/splash_screen.dart';
import 'package:provider/provider.dart';

import 'login_regis/register.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserTypeProvider()),
        ChangeNotifierProvider(create: (context) => UserUuidProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KaamChor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // primaryColor: const Color(0xFF94DAC1),
        // scaffoldBackgroundColor: const Color(0xFFBAE1E7),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Colors.black87,
          ),
        ),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}
