import 'package:flutter/material.dart';

void main() {
  // เริ่มต้นการรันแอปพลิเคชันด้วย Widget ชื่อ 'SimpleLoginPage'
  runApp(const SimpleLoginPage());
}

// ----------------------------------------------------
// 1. Widget หลัก: SimpleLoginPage (StatelessWidget)
// ใช้สำหรับตั้งค่า MaterialApp และ Theme
// ----------------------------------------------------
class SimpleLoginPage extends StatelessWidget {
  const SimpleLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'หน้าเข้าสู่ระบบ',
      theme: ThemeData(
        // กำหนดสีหลักของแอป
        primarySwatch: Colors.teal,
      ),
      // กำหนดหน้าจอเริ่มต้น
      home: const LoginPageBody(),
    );
  }
}

// ----------------------------------------------------
// 2. Widget เนื้อหา: LoginPageBody (StatefulWidget)
// เราใช้ StatefulWidget เพราะต้อง 'จำ' ข้อความที่ผู้ใช้พิมพ์
// ----------------------------------------------------
class LoginPageBody extends StatefulWidget {
  const LoginPageBody({super.key});

  @override
  State<LoginPageBody> createState() => _LoginPageBodyState();
}

class _LoginPageBodyState extends State<LoginPageBody> {
  // 🔑 ตัวแปรสำคัญ 🔑
  // ใช้สำหรับอ่านค่าจากช่องกรอกข้อความ (TextFormField)
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // ฟังก์ชันนี้จะทำงานเมื่อปุ่ม "เข้าสู่ระบบ" ถูกกด
  void handleLogin() {
    // ดึงค่าข้อความล่าสุดจาก Controller
    final String email = emailController.text;
    final String password = passwordController.text;

    // ตรวจสอบแบบง่าย (ห้ามปล่อยว่าง)
    if (email.isEmpty || password.isEmpty) {
      // ถ้ามีช่องว่าง ให้แสดงข้อความเตือน
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอก Email และ Password ให้ครบถ้วน!'),
          backgroundColor: Colors.red,
        ),
      );
      return; // หยุดการทำงาน
    }

    // ถ้าไม่ว่าง: แสดงผลลัพธ์ว่า Logged in
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เข้าสู่ระบบสำเร็จ! Email: $email'),
        backgroundColor: Colors.green,
      ),
    );

    // ในแอปจริง คุณจะส่งค่า email และ password ไปตรวจสอบกับเซิร์ฟเวอร์ที่นี่
    print('Email ที่กรอก: $email');
    print('Password ที่กรอก: $password');
  }

  // สิ่งนี้สำคัญ: ทำความสะอาด Controller เมื่อ Widget หายไปจากหน้าจอ
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // ----------------- ส่วนการสร้างหน้าตา (UI) -----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("หน้าเข้าสู่ระบบ"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      // Center + SingleChildScrollView: จัดเนื้อหาอยู่กลาง และป้องกันข้อความล้นเมื่อคีย์บอร์ดขึ้น
      body: Center(
        child: SingleChildScrollView(
          // Padding: เว้นระยะขอบรอบๆ เนื้อหา
          padding: const EdgeInsets.all(24.0),
          child: Column(
            // mainAxisSize.min: ทำให้ Column ใช้พื้นที่แค่ที่จำเป็น (ไม่ยืดเต็มจอ)
            mainAxisSize: MainAxisSize.min,
            // crossAxisAlignment.stretch: ทำให้ช่องกรอกและปุ่ม ยืดเต็มความกว้าง
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // ไอคอนแสดงสัญลักษณ์ Login
              const Icon(Icons.person_pin_circle, size: 80, color: Colors.teal),
              const SizedBox(height: 30),

              // ----------------- A. ช่องกรอก Email -----------------
              TextFormField(
                controller:
                    emailController, // เชื่อมต่อกับตัวแปร emailController
                keyboardType: TextInputType
                    .emailAddress, // เปลี่ยนคีย์บอร์ดให้เหมาะกับการพิมพ์อีเมล
                decoration: const InputDecoration(
                  labelText: 'อีเมล', // ข้อความคำแนะนำ
                  border: OutlineInputBorder(), // เพิ่มกรอบสี่เหลี่ยม
                  prefixIcon: Icon(Icons.email), // เพิ่มไอคอนด้านหน้า
                ),
              ),
              const SizedBox(height: 15), // เว้นระยะห่าง
              // ----------------- B. ช่องกรอก Password -----------------
              TextFormField(
                controller:
                    passwordController, // เชื่อมต่อกับตัวแปร passwordController
                obscureText:
                    true, // ตั้งค่านี้เพื่อให้ซ่อนข้อความ (แสดงเป็นจุด)
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 30), // เว้นระยะห่างก่อนปุ่ม
              // ----------------- C. ปุ่ม Login -----------------
              ElevatedButton(
                onPressed:
                    handleLogin, // เมื่อกดปุ่ม ให้เรียกฟังก์ชัน handleLogin()
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.teal, // ใช้สีเดียวกับ AppBar
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'เข้าสู่ระบบ',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
