import 'package:flutter/material.dart';
import 'homepage.dart';
import 'DailyRemindersPage.dart';
import 'AddMedicinePage.dart';

class Indexpage extends StatefulWidget {
  final String userName;
  const Indexpage({super.key,required this.userName});

  @override
  State<Indexpage> createState() => _IndexpageState();
}
class _IndexpageState extends State<Indexpage> {
  int _bottomNavbar=0;
  late List<Widget>_pages;
  @override
  void initState(){
    super.initState();
    _pages= [HomePage(userName:widget.userName),
    AddMedicinePage(),
    RemindersPage(),
  ];}
  String _gettitle(int index){
    switch (index){
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'صفحة الاضافة';
      case 2:
        return 'صفحة التذكيرات';
      default :
        return 'data';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFFE6E5E4),
      body: IndexedStack(
        index: _bottomNavbar,
        children:_pages ,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFFE6E5E4),
        currentIndex: _bottomNavbar,
        onTap: (index){
          setState(() {
            _bottomNavbar=index;
          });
        },
        unselectedItemColor: Colors.grey[700],
        selectedItemColor: Color(0xFF536878),
        items: [
          BottomNavigationBarItem(label: 'الرئيسية', icon: Icon(Icons.home,size: 25,)),
          BottomNavigationBarItem(label: 'الاضافة', icon: Icon(Icons.add_circle,size: 25,)),
          BottomNavigationBarItem(label: 'التذكيرات', icon: Icon(Icons.notifications,size: 25,)),



        ],
      ),
    );
  }
}