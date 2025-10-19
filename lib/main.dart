import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String zikr = "اذكر الله";
  int currentCount = 0;

  // عدادات منفصلة لكل زر
  int subhanCount = 0;
  int hamdCount = 0;
  int akbarCount = 0;

  void updateZikr(String newZikr) {
    setState(() {
      zikr = newZikr;

      if (newZikr == "سبحان الله") {
        subhanCount++;
        currentCount = subhanCount;
      } else if (newZikr == "الحمد لله") {
        hamdCount++;
        currentCount = hamdCount;
      } else if (newZikr == "الله اكبر") {
        akbarCount++;
        currentCount = akbarCount;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFE4F6FF),
        appBar: AppBar(
          backgroundColor: const Color(0xFF9ED8FF),
          title: const Center(
            child: Text(
              "السبحة الالكترونية",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(zikr, style: const TextStyle(fontSize: 22)),
            Text(
              "$currentCount",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => updateZikr("الله اكبر"),
                  child: const Text("الله اكبر"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => updateZikr("الحمد لله"),
                  child: const Text("الحمد لله"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => updateZikr("سبحان الله"),
                  child: const Text("سبحان الله"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}