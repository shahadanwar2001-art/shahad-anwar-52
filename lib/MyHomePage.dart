import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

// تأكدي أن هذا الملف موجود في مجلد lib بنفس هذا الاسم بالضبط
import 'FilesText.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // تعريف وحدات التحكم للنصوص
  TextEditingController _noteController = TextEditingController();
  TextEditingController filename = TextEditingController();

  FilePickerResult? result;
  String? file2;

  // استدعاء الكلاس المساعد الذي استخرجناه من الصورة الأولى
  FilesText txt = FilesText();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('الملفات'),
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
                child: Column(
                  children: [
                  // حقل إدخال الملاحظة
                  TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    labelText: "ادخل ملاحظة هنا",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 30),

                // حقل إدخال اسم الملف
                TextField(
                  controller: filename,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "اسم الملف",
                    hintText: 'ادخل اسم الملف الجديد المراد انشاؤه',
                  ),
                ),
                const SizedBox(height: 30),

                // سطر الأزرار الخاص بالإنشاء والتعديل
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        // استدعاء دالة إنشاء ملف جديد
                        await txt.newFile(filename.text, _noteController.text);
                        setState(() {});
                      },
                      child: const Text("إنشاء ملف"),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowedExtensions: ['txt'],
                          );

                          if (result != null && !kIsWeb) {
                            String path = result!.files.single.path!;
                            File file = File(path);
                            // تحديد المسار في مجلد المستندات بالجهاز
                            String newPath = "/storage/emulated/0/Documents/${result!.files.single.name}";

                            File permanentFile = await file.copy(newPath);
                            await txt.savetext(permanentFile, _noteController.text);
                          } else {
                            print("لم يتم اختيار ملف");
                          }
                        } catch (_) {}
                        super.setState(() {});
                      },
                      child: const Text("اختيار الملف المراد تعديله"),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // زر فتح الملف
                ElevatedButton(
                    onPressed: () async {
                      try {
                        result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['txt'],);
                        if (result != null && !kIsWeb) {
                          file2 = result!.files.single.path!;
                          txt.openfile(file2!); // استدعاء دالة الفتح
                        }
                      } catch (_) {}
                    },
                  child: const Text("فتح الملف"),
                ),
                  ],
                ),
            ),
        ),
    );
  }
}