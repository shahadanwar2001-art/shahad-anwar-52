import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:open_filex/open_filex.dart';

class FilesText {
  // دالة إنشاء ملف جديد
  newFile(String filename, String note) async {
    final File file = File('/storage/emulated/0/Documents/' + filename + ".txt");
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }
    await file.writeAsString(note + "\n", mode: FileMode.append);
  }

  // دالة التعديل
  savetext(File file, String note) async {
    await file.writeAsString(note + "\n", mode: FileMode.append);
  }

  // دالة الفتح
  openfile(String path) {
    OpenFilex.open(path);
  }
}