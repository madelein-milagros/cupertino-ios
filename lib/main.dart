import 'package:flutter/cupertino.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'App Alumnos',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        primaryColor: Color(0xFF765CB2),
        barBackgroundColor: Color(0xFF131A36),
        scaffoldBackgroundColor: Color(0xFFFFC6F4),
        brightness: Brightness.light,
      ),
      home: LoginScreen(),
    );
  }
}