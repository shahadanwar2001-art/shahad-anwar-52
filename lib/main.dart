import 'package:flutter/material.dart';
import 'DatabaseHelper.dart';

void main() {
  runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage()
  ));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final SqlDb sqlDb = SqlDb();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _updateController = TextEditingController();

  List<Map> _notes = [];
  bool _isLoading = true; // مؤشر تحميل

  @override
  void initState() {
    super.initState();
    refreshNotes();
  }

  // دالة لجلب البيانات وتحديث الواجهة
  Future<void> refreshNotes() async {
    setState(() => _isLoading = true);
    List<Map> response = await sqlDb.readData("SELECT * FROM notes");
    setState(() {
      _notes = response;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('ملاحظاتي الذكية'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
          children: [
      // منطقة إضافة الملاحظة الجديدة
      Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                hintText: 'اكتب ملاحظة جديدة...',
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.blue, size: 30),
            onPressed: () async {
              if (_noteController.text.isNotEmpty) {
                await sqlDb.insertData("INSERT INTO notes (note) VALUES ('${_noteController.text}')");
                _noteController.clear();
                refreshNotes();
              }
            },
          ),
        ],
      ),
    ),

    // عرض القائمة
    Expanded(
    child: _isLoading
    ? const Center(child: CircularProgressIndicator()) // شكل التحميل
        : _notes.isEmpty
    ? const Center(child: Text("لا توجد ملاحظات حالياً"))
        : ListView.builder(
    itemCount: _notes.length,
    itemBuilder: (context, index) {
    final note = _notes[index];
    return Card(
    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: ListTile(
    leading: CircleAvatar(child: Text("${note['id']}")),
    title: Text(note['note']),
    trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
    // زر التعديل
    IconButton(
    icon: const Icon(Icons.edit, color: Colors.orange),
    onPressed: () {
    _updateController.text = note['note'];
    _showUpdateDialog(note['id']);
    },
    ),
    // زر الحذف
    IconButton(
    icon: const Icon(Icons.delete, color: Colors.red),
    onPressed: () async {await sqlDb.deleteData("DELETE FROM notes WHERE id = ${note['id']}");
    refreshNotes();
    },
    ),
    ],
    ),
    ),
    );
    },
    ),
    ),
          ],
      ),
    );
  }

  // نافذة التعديل
  void _showUpdateDialog(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تعديل الملاحظة"),
        content: TextField(controller: _updateController),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          ElevatedButton(
            onPressed: () async {
              await sqlDb.updateData("UPDATE notes SET note = '${_updateController.text}' WHERE id = $id");
              Navigator.pop(context);
              refreshNotes();
            },
            child: const Text("تحديث"),
          ),
        ],
      ),
    );
  }
}