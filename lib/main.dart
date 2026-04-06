import 'package:flutter/material.dart';
import 'DatabaseHelper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SQLite Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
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

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM notes");
    setState(() {
      _notes = response;
    });
  }

  Future<void> insertNote() async {
    if (_noteController.text.isNotEmpty) {
      int response = await sqlDb.insertData(
          "INSERT INTO notes ('note') VALUES ('${_noteController.text}')");
      if (response > 0) {
        _noteController.clear();
        fetchNotes();
      }
    }
  }

  Future<void> updateNote(int id) async {
    int response = await sqlDb.updateData(
        "UPDATE notes SET note = '${_updateController.text}' WHERE id = $id");
    if (response > 0) {
      Navigator.pop(context);
      _updateController.clear();
      fetchNotes();
    }
  }

  Future<void> deleteNote(int id) async {
    int response = await sqlDb.deleteData("DELETE FROM notes WHERE id = $id");
    if (response > 0) {
      fetchNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                hintText: "Enter a Note",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => insertNote(),
              child: const Text("Add Note", style: TextStyle(fontSize: 18)),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text("${_notes[index]['note']}"),
                      subtitle: Text("ID: ${_notes[index]['id']}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.grey),
                            onPressed: () => showUpdateDialog(
                                _notes[index]['id'], _notes[index]['note']),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.grey),
                            onPressed: () => deleteNote(_notes[index]['id']),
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
      ),
    );
  }void showUpdateDialog(int id, String currentNote) {
    _updateController.text = currentNote;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Update Note",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: _updateController,
              decoration: const InputDecoration(labelText: "New Note"),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () => updateNote(id),
                child: const Text("Update"),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}