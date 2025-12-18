import 'package:flutter/material.dart';

void main() {
  runApp(const ClassroomApp());
}

class ClassroomApp extends StatelessWidget {
  const ClassroomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh sách lớp học',
      theme: ThemeData(useMaterial3: true),
      home: const LopHocPage(),
    );
  }
}

class LopHocPage extends StatelessWidget {
  const LopHocPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lopHocList = [
      {
        "ten": "XML và ứng dụng - Nhóm 1",
        "ma": "2025-2026.1.TIN4583.001",
        "hocVien": 58,
        "bg":
            "data:image/jpeg;base64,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",
      },
      {
        "ten": "Lập trình ứng dụng cho các thiết bị di động - Nhóm 6",
        "ma": "2025-2026.1.TIN4403.006",
        "hocVien": 55,
        "bg":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThs01yB28ipu-XMUvigKWgIRkOsldjKx_0qA&s?w=800",
      },
      {
        "ten": "Lập trình ứng dụng cho các thiết bị di động - Nhóm 5",
        "ma": "2025-2026.1.TIN4403.005",
        "hocVien": 52,
        "bg":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7Od54DVTdy1z2mBVtKEGihMHx2xQ2qTTJKQ&s",
      },
      {
        "ten": "Lập trình ứng dụng cho các thiết bị di động - Nhóm 4",
        "ma": "2025-2026.1.TIN4403.004",
        "hocVien": 50,
        "bg":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSK16JB-lwEqUSuLGCPbiDOzKOay8w6OGIqyw&s",
      },
      {
        "ten": "Lập trình ứng dụng cho các thiết bị di động - Nhóm 3",
        "ma": "2025-2026.1.TIN4403.003",
        "hocVien": 52,
        "bg":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKMYfvfab6OEo_sQGweoY1RlD1Wfly0kuyAw&s",
      },
      {
        "ten": "Lập trình ứng dụng cho các thiết bị di động - Nhóm 3",
        "ma": "2025-2026.1.TIN4403.003",
        "hocVien": 52,
        "bg":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOcna_Qjcw04ZdT2DDcAPMb4KGFBhfUgFa4Q&s",
      },
    ];

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: lopHocList.length,
        itemBuilder: (context, index) {
          final lop = lopHocList[index];
          return buildLopHocCard(lop);
        },
      ),
    );
  }

  Widget buildLopHocCard(Map<String, dynamic> lop) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(lop["bg"]),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Hiệu ứng làm mờ và overlay tối để dễ đọc chữ
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.1),
                  ],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
            ),
            // Nội dung lớp học
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lop["ten"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lop["ma"],
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const Spacer(),
                  Text(
                    "${lop["hocVien"]} học viên",
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ],
              ),
            ),
            // Nút menu 3 chấm
            const Positioned(
              top: 10,
              right: 10,
              child: Icon(Icons.more_vert, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
