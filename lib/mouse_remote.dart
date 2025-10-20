import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:remote_mouce/screens/home/home_screen.dart';

class MouseRemote extends StatelessWidget {
  const MouseRemote({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Remote Mouse',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF667eea),
          brightness: Brightness.dark,
        ),
        fontFamily: 'System',
      ),
      home: const HomeScreen(),
    );
  }
}
