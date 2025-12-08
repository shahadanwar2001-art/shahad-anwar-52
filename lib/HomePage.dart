import 'package:flutter/material.dart';
class HomePage extends StatefulWidget {
  final String userName;
  const HomePage({super.key,required this.userName});
  @override
  State<HomePage> createState() => _HomepageState();
}
class _HomepageState extends State<HomePage> {
  void _navigateTo(BuildContext context, String routeName) {
    Navigator.of(context).pop();
    Navigator.of(context).pushNamed(routeName);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFFE6E5E4),
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'),
        backgroundColor: Color(0xFFE6E5E4),
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor:Color(0xFF708090),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF708090),),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child:Row(
                  children: [
                     CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.person, size: 40, color: Color(0xFF536878))),
                     SizedBox(width: 15),
                    Text(' ${widget.userName}أهلاً بك يا ', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xFFE7F5DC)),
              title: const Text('الإعدادات', style: TextStyle(color: Colors.white,fontSize: 18)),
              onTap: () {
                 Navigator.pop(context); Navigator.pushNamed(
                    context, '/settings', arguments: {'userName': widget.userName});
                  },
                ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.notifications, color: Color(0xFFE7F5DC)),
              title: const Text('التذكيرات', style: TextStyle(color: Colors.white,fontSize: 18)),
              onTap: () {
                _navigateTo(context, '/reminders');
              },
            ),
            const Divider(),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.medication,
              size: 50,
              color: Color(0xFF536878),
            ),
            const SizedBox(height: 20),
            const Text(
              'الصفحة الرئيسية',
              style: TextStyle(fontSize: 40, color: Colors.black, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'لا يوجد أدوية مضافة حاليًا'
                  '\nاضغط على الزر لإضافة دواء جديد',
              style: TextStyle(fontSize: 25, color: Colors.black87),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _navigateTo(context, '/add_medicine');
        },
        label: const Text(''),
        icon: const Icon(Icons.add),
        backgroundColor: Color(0xFF536878),
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}