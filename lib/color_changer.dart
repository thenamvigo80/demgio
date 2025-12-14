import 'package:flutter/material.dart';
import 'dart:math';

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  // Danh sách màu và tên màu
  final List<Map<String, dynamic>> colors = [
    {'color': Colors.red, 'name': 'Đỏ'},
    {'color': Colors.green, 'name': 'Xanh lá'},
    {'color': Colors.blue, 'name': 'Xanh dương'},
    {'color': Colors.yellow, 'name': 'Vàng'},
    {'color': Colors.purple, 'name': 'Tím'},
    {'color': Colors.orange, 'name': 'Cam'},
    {'color': Colors.pink, 'name': 'Hồng'},
    {'color': Colors.cyan, 'name': 'Xanh ngọc'},
  ];

  late Map<String, dynamic> currentColor;

  @override
  void initState() {
    super.initState();
    currentColor = colors[4]; // Màu mặc định: Tím
  }

  void changeColor() {
    final random = Random();
    setState(() {
      currentColor = colors[random.nextInt(colors.length)];
    });
  }

  void resetColor() {
    setState(() {
      currentColor = colors[4]; // Quay lại tím
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor['color'],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'Ứng dụng đổi màu nền',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màu hiện tại',
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              currentColor['name'],
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Đổi màu'),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Đặt lại'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
