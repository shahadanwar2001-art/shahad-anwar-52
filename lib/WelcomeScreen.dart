import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFFEAE0C8),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
             SizedBox(height: 80),
             Icon(
              Icons.healing_sharp,
              size: 100,
              color: Color(0xFF536878),
            ),
            Text(
             'دوائي',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
             SizedBox(height: 16),
             Text(
              'مساعدك الشخصي لادارة الأدوية',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                color: Colors.black,
              ),
            ),
           SizedBox(height: 40),
            _buildFeatureContainer(
              title: 'تذكير ذكي',
              subtitle: 'لن تنسى موعد دوائك أبداً',
              icon: Icons.notifications,
            ),
             SizedBox(height: 20),
            _buildFeatureContainer(
              title: 'تتبع يومي',
              subtitle: 'سجل كامل لجميع جرعاتك',
              icon: Icons.calendar_month,
            ),
             SizedBox(height: 20),
            _buildFeatureContainer(
              title: 'إدارة شاملة',
              subtitle: 'نظم جميع أدويتك في مكان واحد',
              icon: Icons.medication,
            ),
             SizedBox(height: 60),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor:  Color(0xFF536878),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child:Text(
                'ابدأ',
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureContainer({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF536878),
        borderRadius: BorderRadius.circular(15),
        boxShadow:  [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children:[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                SizedBox(height: 2,),
                Text(
                  subtitle,
                  style:  TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
          SizedBox(width: 10,),
          Icon(icon, color: Colors.white, size: 32),
           SizedBox(width: 5),
        ],
      ),
    );
  }
}