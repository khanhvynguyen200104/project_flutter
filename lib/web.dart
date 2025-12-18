import 'package:flutter/material.dart';

// ❌ KHÔNG CẦN main() Ở FILE BÀI
// void main() {
//   runApp(const MyApp());
// }

// ✅ ĐỔI MyApp → MyWeb
class MyWeb extends StatelessWidget {
  const MyWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoFourRowsPage();
  }
}

class DemoFourRowsPage extends StatelessWidget {
  const DemoFourRowsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ===== Hàng 1: Ảnh =====
            Image.network(
              'https://images.unsplash.com/photo-1501785888041-af3ef285b470?ixlib=rb-4.0.3&auto=format&fit=crop&w=1080&q=80',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            // ===== Hàng 2: Tiêu đề + sao =====
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Oeschinen Lake Campground",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Kandersteg, Switzerland",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.star, color: Colors.red),
                  Text("41"),
                ],
              ),
            ),

            // ===== Hàng 3: Nút =====
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButtonColumn(Icons.call, "CALL"),
                  _buildButtonColumn(Icons.near_me, "ROUTE"),
                  _buildButtonColumn(Icons.share, "SHARE"),
                ],
              ),
            ),

            // ===== Hàng 4: Nội dung =====
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Lake Oeschinen lies at the foot of the Blüemlisalp "
                "in the Bernese Alps. Situated 1,578 meters above sea "
                "level, it is one of the larger Alpine Lakes. A gondola "
                "ride from Kandersteg, followed by a half-hour walk "
                "through pastures and pine forest, leads you to the lake, "
                "which warms to 20 degrees Celsius in the summer. "
                "Activities enjoyed here include rowing, and riding the "
                "summer toboggan run.",
                softWrap: true,
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // helper
  Widget _buildButtonColumn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
