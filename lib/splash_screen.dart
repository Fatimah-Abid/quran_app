import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _displayedText = '';
  final String _fullText = 'القرآن الكريم';
  final int _textSpeed = 200;

  @override
  void initState() {
    super.initState();
    _typeText();
    Timer(const Duration(seconds: 4), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen()));
    });
  }

  // Function to simulate the typing effect (no cursor)
  void _typeText() {
    Future.delayed(Duration(milliseconds: _textSpeed), () {
      if (_displayedText.length < _fullText.length) {
        setState(() {
          _displayedText += _fullText[_displayedText.length];
        });
        _typeText();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset('assets/images/front-pic.png', fit: BoxFit.cover),
          // Typing text
          Center(
            child: DefaultTextStyle(
              style: const TextStyle(
                fontSize: 38.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'sans-serif', // If using a custom font
              ),
              child: Text(
                _displayedText,
                style: const TextStyle(
                  fontSize: 38.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'sans-serif',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
