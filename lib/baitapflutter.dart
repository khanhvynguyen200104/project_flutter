import 'package:flutter/material.dart';

// IMPORT CÁC BÀI
import 'my_home_page.dart';
import 'web.dart';
import 'danhsachlop.dart';
import 'guide_layout.dart';
import 'booking.dart';
import 'demso.dart';
import 'demthoigian.dart';
import 'doimau.dart';
import 'dangnhap.dart';
import 'dangky.dart';
import 'my_BMI.dart';
import 'My_report.dart';
import 'my_product.dart';
import 'Article.dart';
import 'FormLogin.dart';

class BaiTapFlutter extends StatefulWidget {
  const BaiTapFlutter({super.key});

  @override
  State<BaiTapFlutter> createState() => _BaiTapFlutterState();
}

class _BaiTapFlutterState extends State<BaiTapFlutter> {
  int currentPage = 0;

  final List<Widget> pages = [
    // TRANG CHÍNH MỚI CỦA BẠN
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo trường hiển thị trực tiếp (Không có hình tròn bao quanh)
          SizedBox(
            width: 180, // Bạn có thể tăng/giảm kích thước tùy ý
            height: 180,
            child: Image.asset(
              'assets/logo_husc.png', // Đảm bảo đã khai báo trong pubspec.yaml
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),

          // Thông tin trường
          const Text(
            'TRƯỜNG ĐẠI HỌC KHOA HỌC',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
              letterSpacing: 1.2,
            ),
          ),
          const Text(
            'ĐẠI HỌC HUẾ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 40),

          // Thông tin cá nhân của Khánh Vy
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigo.withOpacity(0.2)),
            ),
            child: Column(
              children: const [
                Text(
                  'Nguyễn Khánh Vy',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Lớp: K46 Công nghệ thông tin',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 9, 8, 8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    const MyHomePage(),
    const MyWeb(),
    const ClassroomApp(),
    MyGuide(),
    const BookingPage(),
    const DemSoPage(),
    const DemThoiGianPage(),
    const DoiMauPage(),
    const MyLogin(),
    MyRegister(),
    const MyBMI(),
    const MyReport(),
    const MyProduct(),
    const MyApp1(),
    const MyLogin1(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài tập Flutter'), centerTitle: true),

      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.indigo, Colors.blue]),
              ),
              child: Row(
                children: const [
                  Icon(Icons.flutter_dash, size: 40, color: Colors.white),
                  SizedBox(width: 12),
                  Text(
                    'Danh sách bài',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  drawerItem(Icons.home, 'Trang chính', 0),
                  drawerItem(Icons.tag_faces, 'Bài 1: Xin chào', 1),
                  drawerItem(Icons.web, 'Bài 2: Web', 2),
                  drawerItem(Icons.class_, 'Bài 3: Danh sách lớp', 3),
                  drawerItem(Icons.view_quilt, 'Bài 4: Layout', 4),
                  drawerItem(Icons.event, 'Bài 5: Booking', 5),
                  drawerItem(Icons.exposure_plus_1, 'Bài 6: Đếm số', 6),
                  drawerItem(Icons.timer, 'Bài 7: Đếm thời gian', 7),
                  drawerItem(Icons.color_lens, 'Bài 8: Đổi màu', 8),
                  drawerItem(Icons.login, 'Bài 9: Đăng nhập', 9),
                  drawerItem(Icons.app_registration, 'Bài 10: Đăng ký', 10),
                  drawerItem(Icons.monitor_weight, 'Bài 11: BMI', 11),
                  drawerItem(Icons.feedback, 'Bài 12: Feedback', 12),
                  drawerItem(Icons.shopping_cart, 'Bài 13: Product', 13),
                  drawerItem(Icons.newspaper, 'Bài 14: News API', 14),
                  drawerItem(Icons.person, 'Bài 15: Profile', 15),
                ],
              ),
            ),
          ],
        ),
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: pages[currentPage],
      ),
    );
  }

  ListTile drawerItem(IconData icon, String title, int index) {
    final isSelected = currentPage == index;

    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.indigo : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.indigo : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.indigo.withOpacity(0.1),
      onTap: () {
        setState(() => currentPage = index);
        Navigator.pop(context);
      },
    );
  }
}
