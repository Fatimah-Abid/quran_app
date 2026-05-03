import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'auth_provider.dart';
import 'splash_screen.dart';
import 'dart:async'; // Add this for runZonedGuarded

void main() async {
  // Catch all errors at the application level
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    try {
      // Initialize Firebase with explicit options from your google-services.json
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: 'AIzaSyAsb--v-nw2Bbil-GorDOm6AxALUQ94Z4g',
          appId: '1:310978662376:android:ba25c516567f3c3d009e5d',
          messagingSenderId: '310978662376',
          projectId: 'quran-6fade',
          storageBucket: 'quran-6fade.firebasestorage.app',
        ),
      );
      print("Firebase initialized successfully");
    } catch (e) {
      print("Firebase initialization error: $e");
    }
    
    runApp(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MyApp(),
      ),
    );
  }, (error, stack) {
    print("FATAL ERROR: $error");
    print("Stack trace: $stack");
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      // Add error handling at the app level
      builder: (context, widget) {
        ErrorWidget.builder = (FlutterErrorDetails details) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'An error occurred: ${details.exception}',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          );
        };
        return widget ?? Container();
      },
      home: const SplashScreen(),
    );
  }
}