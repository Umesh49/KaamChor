import 'package:flutter/material.dart';
import 'package:kaamchor/router.dart';
import 'package:kaamchor/selectionPage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserTypeProvider(),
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
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Colors.black87,
          ),
        ),
        useMaterial3: true,
      ),
      initialRoute: "/splashScreen",
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
