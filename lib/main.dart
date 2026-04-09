import 'package:flutter/material.dart';
import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Excel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Homepage(),
    );
  }
}






class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Map<String, dynamic>> excelData = [];
  Future<void> _pickAndImportExcel() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
      );
      if (result == null || result.files.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('لم يتم اختيار أي ملف'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      final pickedFile = result.files.single;
      final filePath = pickedFile.path!;
      final fileName = pickedFile.name;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم اختيار الملف: $fileName'),
          backgroundColor: Colors.green,
        ),
      );

      final file = File(filePath);
      final bytes = await file.readAsBytes();

      final excel = Excel.decodeBytes(bytes);

      final sheet = excel.tables['Sheet1'] ?? excel.tables.values.first;

      excelData.clear();

      for (int rowIndex = 1; rowIndex < sheet!.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];

        final productName = row[0]?.value.toString() ?? '';
        final productPrice = row[1]?.value.toString() ?? '';

        excelData.add({
          'name': productName,
          'price': productPrice,
        });
      }

      setState(() {});
    } catch (e, stack) {
      print('خطأ أثناء استيراد الملف: $e');
      print(stack);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('حدث خطأ أثناء استيراد الملف'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/w.jpg'),
                fit: BoxFit.cover,
              ),
            ),

            child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                    children: [
                    const SizedBox(height: 40),


                ElevatedButton(
                  onPressed: _pickAndImportExcel,
                  style: ElevatedButton.styleFrom(
                    padding:  EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    textStyle:  TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child:  Text('استيراد ملف Excel'),
                ),

                SizedBox(height: 20),


                Expanded(
                    child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      child: excelData.isEmpty ? Center(
                        child: Text(
                          'لا توجد بيانات حتى الآن',
                          style: TextStyle(fontSize: 18),
                        ),
                      ) : ListView.builder(
                        itemCount: excelData.length,
                        itemBuilder: (context, index) {
                          final item = excelData[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 40,
                                  child: Text(
                                    '${index + 1}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    item['name'],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                                Text(
                                  item['price'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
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