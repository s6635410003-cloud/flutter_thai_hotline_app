import 'package:flutter/material.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 48, 48, 116),
        // ปุ่มย้อนกลับแบบในรูป
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Color.fromARGB(255, 255, 255, 255)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'สายด่วน THAILAND',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 255, 255, 255)),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                'ผู้จัดทำ',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              // 1. ส่วนโลโก้มหาวิทยาลัย (สี่เหลี่ยมตามรูป)
              Container(
                width: 150,
                height: 150,
                color: Colors.grey[200], // พื้นหลังสีเทาอ่อนกรณีไม่มีรูป
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/sau1.png', // <-- ใส่รูปโลโก้มอที่นี่
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.image,
                        size: 50,
                        color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                'มหาวิทยาลัยเอเชียอาคเนย์',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              // 2. ส่วนรูปโปรไฟล์นักศึกษา (วงกลมตามรูป)
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      width: 1),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/pek.jpg', // <-- ใส่รูปนักศึกษาที่นี่
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person,
                        size: 100,
                        color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 3. ส่วนข้อมูลนักศึกษา (จัดวางแบบในรูป)
              const Text('รหัสนักศึกษา: 6635410003',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('ชื่อ-สกุล: นายภาณุวัฒน์ กันต์พงษ์',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Email: s6635410003@sau.ac.th',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('สาขาวิชา: ระบบสารสนเทศเพื่อธุรกิจดิจิทัล',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('คณะ: บริหารธุรรกิจ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
