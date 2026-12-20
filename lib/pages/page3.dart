import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 3 - Trang cuối'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, size: 90, color: Colors.green),
            const SizedBox(height: 16),
            const Text(
              'Bạn đã đến trang cuối (Page 3)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Đúng yêu cầu đề: sử dụng Navigator.pop(context)
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Quay lại (Navigator.pop)'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                // Về thẳng Page 1
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Về thẳng Page 1'),
            ),
          ],
        ),
      ),
    );
  }
}