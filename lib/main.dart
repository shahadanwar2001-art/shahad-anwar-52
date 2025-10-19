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
  int subhan = 0;
  int hamd = 0;
  int akbar = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF8EBFF),
        appBar: AppBar(
          backgroundColor: const Color(0xFFD8B8FF),
          title: const Center(
            child: Text(
              "سبحه الكترونيه",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("سبحان الله", style: TextStyle(fontSize: 18)),
            Text("$subhan", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  subhan++;
                });
              },
              child: const Text("سبحان الله"),
            ),
            const SizedBox(height: 25),
            const Text("الحمد لله", style: TextStyle(fontSize: 18)),
            Text("$hamd", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  hamd++;
                });
              },
              child: const Text("الحمد لله"),
            ),
            const SizedBox(height: 25),
            const Text("الله اكبر", style: TextStyle(fontSize: 18)),
            Text("$akbar", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  akbar++;
                });
              },
              child: const Text("الله اكبر"),
            ),
          ],
        ),
      ),
    );
  }
}

