import 'package:flutter/material.dart';
import 'baitapflutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập Flutter',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 57, 87, 220),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 245, 245, 245),

        // ĐỔI MÀU APPBAR Ở ĐÂY
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(
            255,
            57,
            87,
            220,
          ), // Thay màu bạn thích vào đây
          foregroundColor: Colors.white, // Màu của chữ và icon (trắng cho nổi)
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const BaiTapFlutter(),
    );
  }
}
