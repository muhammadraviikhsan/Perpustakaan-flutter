import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// BARIS IMPORT YANG WAJIB ADA DI SINI:
import 'screens/login_screen.dart'; 

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Perpustakaan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // MENGARAHKAN HALAMAN PERTAMA KE LOGIN SCREEN
      home: const LoginScreen(), 
    );
  }
}