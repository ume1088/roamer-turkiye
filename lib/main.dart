import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/storage_service.dart';
import 'theme.dart';

void main() {
  runApp(const RoamerApp());
}

/// Root widget. Decides whether to open Login or Home
/// depending on whether a user is already logged in.
class RoamerApp extends StatelessWidget {
  const RoamerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roamer Türkiye',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: FutureBuilder<Map<String, dynamic>?>(
        future: StorageService.currentUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return snapshot.data == null
              ? const LoginScreen()
              : const HomeScreen();
        },
      ),
    );
  }
}
