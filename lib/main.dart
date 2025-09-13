import 'package:flutter/material.dart';
import 'screens/role_selection.dart';
import 'screens/signup.dart';
import 'screens/signin.dart';
import 'screens/admin_signup.dart';

void main() {
  runApp(SecureSignApp());
}

class SecureSignApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 🚫 disable debug banner
      title: 'SecureSign',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        scaffoldBackgroundColor: Colors.lightBlue[50],
      ),
      home: RoleSelectionScreen(),
    );
  }
}
