import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class SqlDb {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initialDb();
      return _db;
    }
    return _db;
  }

  initialDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'shop.db');
    return await openDatabase(path, onCreate: _onCreate, version: 1);
  }

  _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE "products" (
        "id" INTEGER PRIMARY KEY AUTOINCREMENT,
        "name" TEXT NOT NULL,
        "price" REAL NOT NULL,
        "category" TEXT NOT NULL,
        "inStock" INTEGER NOT NULL
      )
    ''');
    print("Database Created");
  }

  readData(String sql) async {
    Database? mydb = await db;
    return await mydb!.rawQuery(sql);
  }

  insertData(String sql) async {
    Database? mydb = await db;
    return await mydb!.rawInsert(sql);
  }

  deleteData(String sql) async {
    Database? mydb = await db;
    return await mydb!.rawDelete(sql);
  }
}


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EditableProductPage(),
    );
  }
}


class EditableProductPage extends StatefulWidget {
  const EditableProductPage({super.key});

  @override
  State<EditableProductPage> createState() => _EditableProductPageState();
}

class _EditableProductPageState extends State<EditableProductPage> {
  final SqlDb sqlDb = SqlDb();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  String _selectedCategory = 'Electronics';
  bool _inStock = true;
  List<Map> _products = [];

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM products");
    setState(() {
      _products = response;
    });
  }

  Future<void> addProduct() async {
    if (_nameController.text.isNotEmpty && _priceController.text.isNotEmpty) {
      await sqlDb.insertData('''
        INSERT INTO products (name, price, category, inStock)
        VALUES ("${_nameController.text}", ${_priceController.text}, "$_selectedCategory", ${_inStock ? 1 : 0})
      ''');
      _nameController.clear();
      _priceController.clear();
      fetchProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("SQLite Editable Table")),
        body: SingleChildScrollView(
            child: Column(
                children: [

            Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
                children: [
                const Text('Add Product', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(controller: _nameController, decoration: const InputDecoration(hintText: "Product Name")),
            TextField(controller: _priceController, decoration: const InputDecoration(hintText: "Product Price"), keyboardType: TextInputType.number),
            DropdownButton<String>(
              value: _selectedCategory,
              isExpanded: true,
              onChanged: (value) => setState(() => _selectedCategory = value!),
              items: const [
              DropdownMenuItem(value: 'Electronics', child: Text('Electronics')),
              DropdownMenuItem(value: 'Clothing', child: Text('Clothing')),
              DropdownMenuItem(value: 'Books', child: Text('Books')),],
            ),
                  SwitchListTile(
                    title: const Text('In Stock'),
                    value: _inStock,
                    onChanged: (value) => setState(() => _inStock = value),
                  ),
                  ElevatedButton(onPressed: addProduct, child: const Text("Add Product")),
                ],
            ),
            ),
                  const Divider(thickness: 2),
                  const Text('Editable Product List', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('ID')),
                        DataColumn(label: Text('Name')),
                        DataColumn(label: Text('Category')),
                        DataColumn(label: Text('Price')),
                        DataColumn(label: Text('In Stock')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: _products.map((product) {
                        return DataRow(cells: [
                          DataCell(Text(product['id'].toString())),
                          DataCell(TextField(controller: TextEditingController(text: product['name']))),
                          DataCell(Text(product['category'])),
                          DataCell(TextField(controller: TextEditingController(text: product['price'].toString()))),
                          DataCell(Switch(value: product['inStock'] == 1, onChanged: (v) {})),
                          DataCell(IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await sqlDb.deleteData("DELETE FROM products WHERE id = ${product['id']}");
                              fetchProducts();
                            },
                          )),
                        ]);
                      }).toList(),
                    ),
                  ),
                ],
            ),
        ),
    );
  }
}