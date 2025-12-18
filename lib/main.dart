import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Lab',
      // ใช้ Theme แบบ Material 3 เพื่อความทันสมัย
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100], // พื้นหลังสีเทาอ่อน สบายตา
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // ฟังก์ชันเปิดลิงก์ (แยกออกมาเพื่อให้โค้ดหลักสะอาด)
  Future<void> _launchURL(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // ใช้ externalApplication เพื่อให้เด้งไปที่แอปฯ นั้นๆ โดยตรง (ถ้ามี)
      throw Exception('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar แบบโปร่งใส เพื่อโชว์ความคลีน
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500), // จำกัดความกว้างไม่ให้ยืดเกินไปในจอคอม
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // ---------------------------------------------------
                // ส่วนรูปภาพ (Avatar) - เพิ่มเงาและขอบ
                // ---------------------------------------------------
                Container(
                  padding: const EdgeInsets.all(4), // ขอบสีขาว
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 70,
                    // ตรวจสอบชื่อไฟล์ให้ตรงกับในโฟลเดอร์ assets จริงๆ
                    backgroundImage: AssetImage('assets/me.jpg'), 
                  ),
                ),
                const SizedBox(height: 20),

                // ---------------------------------------------------
                // ส่วนข้อมูลส่วนตัว (Header Text)
                // ---------------------------------------------------
                const Text(
                  'ทัตพงศ์ พงศ์สุวากร',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'วิทยาการคอมพิวเตอร์และสารสนเทศ',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 Text(
                  'มหาวิทยาลัยขอนแก่น วิทยาเขตหนองคาย',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                
                const SizedBox(height: 30),

// -------------------------------------------------------
// +++ เพิ่มส่วนนี้เข้าไปครับ (Bio / Vision) +++
// -------------------------------------------------------
const SizedBox(height: 20), // เว้นระยะห่างนิดนึง
Container(
  width: double.infinity, // ความกว้างเต็มจอ
  padding: const EdgeInsets.symmetric(horizontal: 10), // เว้นขอบซ้ายขวา
  child: Column(
    children: [
      Text(
        '" ภาษาหลัก Python และ JavaScript - ถึงทักษะภาษาโปรเเกรมอื่นไม่เก่งเท่าคนอื่น ไม่เน้นโชว์อวด เเต่เน้นดูเเลครอบครัวได้ เเละเรียนต่อปริญญาโท ด้วยกำลังตนเองไปสู่พัฒนาประเทศ"', // **แก้ข้อความตรงนี้**
        textAlign: TextAlign.center, // จัดกึ่งกลาง
        style: TextStyle(
          fontSize: 16,
          fontStyle: FontStyle.italic, // ตัวเอียงดูเท่ๆ
          color: Colors.grey[700], 
          fontWeight: FontWeight.w400,
        ),
      ),
      const SizedBox(height: 5),
      Text(
        "Developer สาย Python/JS • Learning • High Security ", // คำคมรอง หรือ Keyword สั้นๆ
        style: TextStyle(
          color: Colors.blueAccent, // สีฟ้าให้ดูเด่นขึ้นมานิดนึง
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2, // เพิ่มระยะห่างตัวอักษร
        ),
      ),
    ],
  ),
),
// -------------------------------------------------------

                // ---------------------------------------------------
                // ส่วนรายละเอียด (Info Card)
                // ---------------------------------------------------
                Card(
                  elevation: 2,
                  surfaceTintColor: Colors.white,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    child: Column(
                      children: [
                        _buildInfoRow(Icons.badge, 'รหัสนักศึกษา', '663450039-7'),
                        const Divider(),
                        _buildInfoRow(Icons.email, 'Email', 'tatpong.p@kkumail.com'), // ใส่เมลมั่วไปก่อน แก้ได้ครับ
                        const Divider(),
                        _buildInfoRow(Icons.code, 'Skill', 'Python'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ---------------------------------------------------
                // ส่วนปุ่ม Social Links (Linktree Style)
                // ---------------------------------------------------
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Contact Me",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 15),

                // ปุ่ม GitHub
                _buildSocialButton(
                  label: 'GitHub',
                  icon: Icons.code, // ใช้ไอคอน Code แทนโลโก้ GitHub (เพราะ Flutter เดิมๆ ไม่มีโลโก้)
                  color: const Color(0xFF24292e), // สีดำ GitHub
                  textColor: Colors.white,
                  onTap: () => _launchURL('https://github.com/oqwhitecat/lab1_profile'), // **เปลี่ยนลิงก์ตรงนี้**
                ),
                const SizedBox(height: 10),

                // ปุ่ม Facebook
                _buildSocialButton(
                  label: 'Facebook',
                  icon: Icons.facebook, 
                  color: const Color(0xFF1877F2), // สีฟ้า Facebook
                  textColor: Colors.white,
                  onTap: () => _launchURL('https://www.facebook.com/oqwhitecat'), // **เปลี่ยนลิงก์ตรงนี้**
                ),
                const SizedBox(height: 10),

                // ปุ่ม Instagram
                _buildSocialButton(
                  label: 'Instagram',
                  icon: Icons.camera_alt, // ใช้กล้องแทน IG
                  color: const Color(0xFFE4405F), // สีชมพู IG
                  textColor: Colors.white,
                  onTap: () => _launchURL('https://www.instagram.com/oqwhitecat/'), // **เปลี่ยนลิงก์ตรงนี้**
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------
  // Custom Widget: สำหรับสร้างแถวข้อมูล (แยกออกมาให้โค้ดสะอาด)
  // ---------------------------------------------------
  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------
  // Custom Widget: สำหรับสร้างปุ่ม Social (แยกออกมาให้โค้ดสะอาด)
  // ---------------------------------------------------
  Widget _buildSocialButton({
    required String label,
    required IconData icon,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity, // ความกว้างเต็มจอ
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: textColor),
        label: Text(label, style: TextStyle(color: textColor, fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // มุมโค้งสวยงาม
          ),
          elevation: 2,
        ),
      ),
    );
  }
}