import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FactScreen extends StatefulWidget {
  const FactScreen({super.key});

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  late Future<String?> _factFuture;

  @override
  void initState() {
    super.initState();
    _factFuture = ApiService.getRandomFact();
  }

  void _refreshFact() {
    setState(() {
      _factFuture = ApiService.getRandomFact();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cat Fact Ngẫu Nhiên')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: FutureBuilder<String?>(
            future: _factFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text(
                  'Lỗi: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                  textAlign: TextAlign.center,
                );
              } else if (snapshot.hasData) {
                return Card(
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      snapshot.data!,
                      style: const TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }
              return const Text('Không có dữ liệu.');
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _refreshFact,
        icon: const Icon(Icons.refresh),
        label: const Text('Làm mới'),
      ),
    );
  }
}