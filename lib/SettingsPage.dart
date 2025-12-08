import 'package:flutter/material.dart';
class SettingsPage extends StatelessWidget {
  final String userName;
  const SettingsPage({super.key, required this.userName});

  Widget _buildSettingItem(
      {required String title, required IconData icon, required VoidCallback onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Color(0xFF536878),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey),
        title: Text(title, style: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.w600)),
        trailing: Icon(Icons.arrow_forward_ios, size: 25),
        onTap: onTap,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final String effectiveUserName = args?['userName'] ?? userName;

    return Scaffold(
      backgroundColor: Color(0xFFE6E5E4),
      appBar: AppBar(title: Text('الإعدادات'),
      backgroundColor: Color(0xFFE6E5E4),),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            Container(
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(color: Color(0xFF536879), borderRadius: BorderRadius.circular(15)),
              child: Row(
                children: [
                   CircleAvatar(radius: 30, backgroundColor: Color(0xFF536878),
                      child: Icon(Icons.person, size: 35, color: Colors.white)),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text('الملف الشخصي', style: TextStyle(fontSize: 25, color: Colors.white)),
                      Text(':الاسم $effectiveUserName', style: TextStyle(color: Colors.white,fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
           Divider(),

            _buildSettingItem(title: 'التنبيهات', icon: Icons.notifications_active_outlined, onTap: ()
            { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('الانتقال لصفحة إدارة التنبيهات'))); }),
            _buildSettingItem(title: 'اللغة (العربية)', icon: Icons.language, onTap: ()
            { ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text('اختيار لغة التطبيق'))); }),
            _buildSettingItem(title: 'الخصوصية والأمان', icon: Icons.lock_outline, onTap: ()
            { ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text('قراءة سياسة الخصوصية'))); }),
            _buildSettingItem(title: 'المساعدة والدعم', icon: Icons.help_outline, onTap: ()
            { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('صفحة المساعدة والأسئلة الشائعة'))); }),
          ],
        ),
      ),
    );
  }
}