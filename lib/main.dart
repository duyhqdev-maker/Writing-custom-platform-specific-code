import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Bắt buộc phải có để dùng MethodChannel

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Native Communication',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ManHinhThucHanh(),
    );
  }
}

class ManHinhThucHanh extends StatefulWidget {
  const ManHinhThucHanh({super.key});

  @override
  State<ManHinhThucHanh> createState() => _ManHinhThucHanhState();
}

class _ManHinhThucHanhState extends State<ManHinhThucHanh> {
  // 1. Khai báo "đường ống" kết nối (Channel)
  static const duongOng = MethodChannel('hoc_tap/hello_channel');
  String _thongbao = 'Chờ nhấn nút...';

  // 2. Hàm gửi yêu cầu xuống Native
  Future<void> _guiYeuCauXuongNative() async {
    try {
      // Gọi hàm có tên là 'layChuoiXinChao' từ Kotlin
      final String ketQua = await duongOng.invokeMethod('layChuoiXinChao');
      setState(() {
        _thongbao = ketQua; // Cập nhật kết quả nhận được từ Kotlin
      });
    } catch (e) {
      setState(() {
        _thongbao = 'Lỗi: $e'; // Hiển thị lỗi nếu có
      });
    }
  }

  // Hàm gửi yêu cầu xuống Native
  Future<void> _tinhTongTaiKotlin() async {
    try{
      final int ketQua = await duongOng.invokeMethod('tinhtong', {
        'a': 17,
        'b': 22
      });
      print('Kết quả là: $ketQua');
    }on PlatformException catch(e){
      print('Lỗi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thực hành Native Flutter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(_thongbao, style: const TextStyle(fontSize: 20, color: Colors.blue)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _guiYeuCauXuongNative,
                  child: const Text('Gọi Kotlin Native'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _tinhTongTaiKotlin,
              child: const Text('Tính tổng'),
            ),
          ],
        ),
      ),
    );
  }
}
