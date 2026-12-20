import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final TextEditingController _radiusController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _handleUpdateRadius() {
    final String rawText = _radiusController.text.trim();
    final double? parsedValue = double.tryParse(rawText);

    if (parsedValue == null || parsedValue < 10 || parsedValue > 200) {
      setState(() {
        _errorText = 'Vui lòng nhập bán kính từ 10 đến 200 pixel';
      });
      return;
    }

    setState(() {
      _errorText = null;
    });

    context.read<ContainerDimensionController>().updateRadius(parsedValue);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 1 - Quản lý Provider'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Lắng nghe thay đổi bán kính thời gian thực bằng Consumer
            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) {
                final double size = controller.radius * 2;
                return Column(
                  children: [
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: size,
                        height: size,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),

            // Ô nhập chỉ nhận số 0-9 và hiển thị lỗi đỏ nếu ngoài khoảng 10-200
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: 'Nhập bán kính mới (10 - 200)',
                hintText: 'Ví dụ: 80',
                border: const OutlineInputBorder(),
                errorText: _errorText,
              ),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: _handleUpdateRadius,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Cập nhật',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),

            // Chuyển sang Page2 qua pushNamed('/second')
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/second');
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}