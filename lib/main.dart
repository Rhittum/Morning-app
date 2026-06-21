import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MorningApp());
}

class MorningApp extends StatelessWidget {
  const MorningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
	width: 120,
	height: 80,
	child: MaterialApp(
		debugShowCheckedModeBanner: false, // Clean up the UI canvas
		theme: ThemeData.dark().copyWith(
			scaffoldBackgroundColor: const Color(0xff11111b), // Deep dark theme
			),
		home: const GreetingScreen(),
		),
	);
    }
}

class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  @override
  void initState() {
    _startDismissTimer();
  }

  void _startDismissTimer() {
    // ⏳ Trigger the self-destruct sequence after 3 seconds
    Timer(const Duration(seconds: 5), () {
      // Closes the application process entirely, clean exit code 0
      SystemNavigator.pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "☀️",
              style: TextStyle(fontSize: 48),
            ),
            SizedBox(height: 16),
            Text(
              "Good Morning!",
              style: TextStyle(
                fontSize: 24,
                fontFamily: 'Courier New',
                fontWeight: FontWeight.bold,
                color: Color(0xffa6e3a1), // Accent Green
              ),
            ),
          ],
        ),
      ),
    );
  }
}
