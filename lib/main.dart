import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'screens/upload_screen.dart';

void main() {
  runApp(const MnistApp());
}

class MnistApp extends StatelessWidget {
  const MnistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MNIST Digit Recognition',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const UploadScreen(),
    );
  }
}
