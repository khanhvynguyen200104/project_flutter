import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Đổi màu nền',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const DoiMauPage(),
    );
  }
}

class DoiMauPage extends StatefulWidget {
  const DoiMauPage({super.key});

  @override
  State<DoiMauPage> createState() => _DoiMauPageState();
}

class _DoiMauPageState extends State<DoiMauPage> {
  Color currentColor = Colors.purple;
  String colorName = "Tím";

  // Danh sách màu & tên tương ứng
  final List<Map<String, dynamic>> colorList = [
    {'color': Colors.red, 'name': 'Đỏ'},
    {'color': Colors.green, 'name': 'Xanh lá'},
    {'color': Colors.blue, 'name': 'Xanh dương'},
    {'color': Colors.orange, 'name': 'Cam'},
    {'color': Colors.pink, 'name': 'Hồng'},
    {'color': Colors.yellow, 'name': 'Vàng'},
    {'color': Colors.teal, 'name': 'Xanh ngọc'},
    {'color': Colors.purple, 'name': 'Tím'},
  ];

  void doiMau() {
    final random = Random();
    final index = random.nextInt(colorList.length);
    setState(() {
      currentColor = colorList[index]['color'];
      colorName = colorList[index]['name'];
    });
  }

  void datLai() {
    setState(() {
      currentColor = Colors.purple;
      colorName = "Tím";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("🎨 Ứng dụng Đổi màu nền"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Màu hiện tại",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              colorName,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: doiMau,
                  icon: const Icon(Icons.color_lens),
                  label: const Text("Đổi màu"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: datLai,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Đặt lại"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[700],
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
