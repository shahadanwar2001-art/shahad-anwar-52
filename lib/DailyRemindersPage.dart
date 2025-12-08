import 'package:flutter/material.dart';
class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE6E5E4),
      appBar: AppBar(
        title: Text('التذكيرات'),
        backgroundColor:  Color(0xFFE6E5E4),
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_active, size: 70, color: Color(0xFF536878)),
            SizedBox(height: 20),
            Text('هذه صفحة التذكيرات', style: TextStyle(fontSize: 28, color: Colors.black87, fontWeight: FontWeight.bold)),
            Text('هنا تظهر جميع التذكيرات النشطة.', style: TextStyle(fontSize:25, color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}