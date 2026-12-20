import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 2 - Trung gian'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer<ContainerDimensionController>(
                builder: (context, controller, child) {
                  return Column(
                    children: [
                      Text(
                        'Bán kính đồng bộ từ Provider:\n${controller.radius.toStringAsFixed(0)} px',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: controller.radius * 2,
                        height: controller.radius * 2,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Page3()),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Sang Page 3 (MaterialPageRoute)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}