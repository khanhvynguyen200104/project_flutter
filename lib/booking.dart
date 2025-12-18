import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ứng dụng Đặt Phòng',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BookingPage(),
    );
  }
}

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Tùy chỉnh màu thanh status bar cho đồng bộ AppBar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFF003399), // xanh đậm
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    final hotels = [
      {
        'name': 'aNhill Boutique',
        'rating': 9.5,
        'reviews': 95,
        'location': 'Huế · Cách bạn 0.6km',
        'room': '1 suite riêng tư: 1 giường',
        'price': 'US\$109',
        'image':
            'https://images.unsplash.com/photo-1560347876-aeef00ee58a1?w=800',
        'breakfast': true,
      },
      {
        'name': 'An Nam Hue Boutique',
        'rating': 9.2,
        'reviews': 34,
        'location': 'Cư Chinh · Cách bạn 0.9km',
        'room': '1 phòng khách sạn: 1 giường',
        'price': 'US\$20',
        'image':
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        'breakfast': true,
      },
      {
        'name': 'Huế Jade Hill Villa',
        'rating': 8.0,
        'reviews': 1,
        'location': 'Cư Chinh · Cách bạn 1.3km',
        'room': '1 biệt thự nguyên căn · 4 giường · 3 phòng ngủ',
        'price': 'US\$285',
        'image':
            'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
        'breakfast': false,
      },
      {
        'name': 'Huế Homestay',
        'rating': 9.0,
        'reviews': 10,
        'location': 'Trường Chinh · Cách bạn 1.5km',
        'room': '1 nhà nghỉ nhỏ · 2 giường · 1 phòng ngủ',
        'price': 'US\$48',
        'image':
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        'breakfast': true,
      },
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.blue[900],
          title: const Text(
            'Xung quanh vị trí hiện tại',
            style: TextStyle(color: Colors.white),
          ),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 12),
            Icon(Icons.notifications_none, color: Colors.white),
            SizedBox(width: 12),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            // 🔍 Thanh tìm kiếm + ngày
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Xung quanh vị trí hiện tại',
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '23 thg 10 – 24 thg 10',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ⚙️ Sắp xếp + Lọc + Bản đồ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.sort, size: 18),
                    SizedBox(width: 4),
                    Text('Sắp xếp'),
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.tune, size: 18),
                    SizedBox(width: 4),
                    Text('Lọc'),
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.map, size: 18),
                    SizedBox(width: 4),
                    Text('Bản đồ'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              '757 chỗ nghỉ',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),

            // 🏨 Danh sách khách sạn
            for (var hotel in hotels) buildHotelCard(hotel),
          ],
        ),
      ),
    );
  }

  Widget buildHotelCard(Map<String, dynamic> hotel) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 Ảnh bên trái
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              hotel['image'],
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                width: 120,
                height: 120,
                color: Colors.grey[300],
                alignment: Alignment.center,
                child: const Icon(
                  Icons.broken_image,
                  size: 40,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // 📄 Thông tin bên phải
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hotel['breakfast'] == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Bao bữa sáng',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                const SizedBox(height: 5),

                // 🏨 Tên khách sạn + ❤️
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        hotel['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.favorite_border, color: Colors.black54),
                  ],
                ),
                const SizedBox(height: 4),

                // ⭐ Điểm đánh giá
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[800],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${hotel['rating']}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      hotel['rating'] >= 9
                          ? 'Xuất sắc'
                          : hotel['rating'] >= 8
                          ? 'Rất tốt'
                          : 'Tốt',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      ' · ${hotel['reviews']} đánh giá',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // 📍 Vị trí và mô tả phòng
                Text(
                  hotel['location'],
                  style: const TextStyle(color: Colors.black87, fontSize: 13),
                ),
                Text(hotel['room'], style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 5),

                // 💰 Giá
                Text(
                  hotel['price'],
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
