import 'package:flutter/material.dart';

void main() {
  runApp(const PracticeApp());
}

class PracticeApp extends StatelessWidget {
  const PracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainHomePage(),
    );
  }
}

class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  // Thông tin sinh viên
  final String fullName = 'Nguyễn Lê Phúc Thịnh';
  final String studentEmail = '0024416432@student.dthu.edu.vn';

  // Trạng thái BottomNavigationBar
  int currentIndex = 0;

  // Khóa và controller cho Form (Bước 3)
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  String selectedGender = 'Nam';
  double selectedAge = 20;

  @override
  void dispose() {
    lastNameController.dispose();
    firstNameController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  // Hàm mở hộp thoại chọn ngày sinh
  Future<void> selectBirthDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2006, 1, 1),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        birthDateController.text =
        '${pickedDate.day.toString().padLeft(2, '0')}/'
            '${pickedDate.month.toString().padLeft(2, '0')}/'
            '${pickedDate.year}';
      });
    }
  }

  // Hàm kiểm tra hợp lệ và gửi Form
  void submitForm() {
    if (formKey.currentState!.validate()) {
      final String submittedName =
          '${lastNameController.text.trim()} ${firstNameController.text.trim()}';
      final String submittedBirthDate = birthDateController.text.trim();
      final int submittedAge = selectedAge.round();
      final String submittedGender = selectedGender;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Chúc mừng!'),
          content: Text(
            'Đã lưu thông tin thành công:\n'
                '• Họ tên: $submittedName\n'
                '• Giới tính: $submittedGender\n'
                '• Độ tuổi: $submittedAge\n'
                '• Ngày sinh: $submittedBirthDate',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng'),
            ),
          ],
        ),
      );

      // Xóa dữ liệu form sau khi gửi hợp lệ
      formKey.currentState!.reset();
      lastNameController.clear();
      firstNameController.clear();
      birthDateController.clear();
      setState(() {
        selectedGender = 'Nam';
        selectedAge = 20;
      });
    }
  }

  // Hàm validator chung: bắt buộc nhập > 3 ký tự
  String? validateMinLength(String? value, String fieldName) {
    if (value == null || value.trim().length <= 3) {
      return '$fieldName phải lớn hơn 3 ký tự';
    }
    return null;
  }

  // Giao diện Bước 3: Form nhập liệu người dùng
  Widget buildUserFormView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Biểu mẫu thông tin người dùng',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Hàng ngang chứa 2 ô Họ và Tên (chia đều bằng Expanded)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => validateMinLength(value, 'Họ'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => validateMinLength(value, 'Tên'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Nhóm RadioButton chọn giới tính (Nam/Nữ)
            const Text(
              'Giới tính:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Nam'),
                    value: 'Nam',
                    groupValue: selectedGender,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() => selectedGender = value!);
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Nữ'),
                    value: 'Nữ',
                    groupValue: selectedGender,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() => selectedGender = value!);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Slider chọn độ tuổi từ 0 đến 100
            Text(
              'Độ tuổi: ${selectedAge.round()}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Slider(
              value: selectedAge,
              min: 0,
              max: 100,
              divisions: 100,
              label: selectedAge.round().toString(),
              onChanged: (value) {
                setState(() => selectedAge = value);
              },
            ),
            const SizedBox(height: 8),

            // Ô ngày sinh có biểu tượng lịch mở showDatePicker()
            TextFormField(
              controller: birthDateController,
              readOnly: true,
              onTap: selectBirthDate,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                hintText: 'Chọn ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: selectBirthDate,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng chọn ngày sinh';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Nút bấm gửi Form
            ElevatedButton(
              onPressed: submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Gửi thông tin',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Giao diện Bước 2: TabBar và TabBarView du lịch
  Widget buildTravelTabView() {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: Colors.blue,
            child: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
                Tab(icon: Icon(Icons.directions_railway), text: 'Tàu hỏa'),
                Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                Center(
                  child: Icon(
                    Icons.directions_car,
                    size: 140,
                    color: Colors.blue,
                  ),
                ),
                Center(
                  child: Icon(
                    Icons.directions_railway,
                    size: 140,
                    color: Colors.orange,
                  ),
                ),
                Center(
                  child: Icon(
                    Icons.directions_bike,
                    size: 140,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Giao diện tab Chụp ảnh minh họa
  Widget buildCameraView() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.camera_alt, size: 100, color: Colors.blueGrey),
          SizedBox(height: 12),
          Text(
            'Màn hình Chụp ảnh',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      buildUserFormView(),
      buildTravelTabView(),
      buildCameraView(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(fullName),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(fullName),
              accountEmail: Text(studentEmail),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage('assets/avatar.jpg'),
              ),
              decoration: const BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Hộp thư'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text('Chính'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Mạng xã hội'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Khuyến mãi'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Tìm kiếm',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Chụp ảnh',
          ),
        ],
      ),
    );
  }
}