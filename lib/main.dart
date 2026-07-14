import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const PlantScreen(),
    );
  }
}

class PlantScreen extends StatefulWidget {
  const PlantScreen({super.key});

  @override
  State<PlantScreen> createState() => _PlantScreenState();
}

class _PlantScreenState extends State<PlantScreen> {
  Database? db;
  List<Map<String, dynamic>> plants = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    initDB();
  }

  Future<void> initDB() async {
    db = await openDatabase(
      join(await getDatabasesPath(), 'plants.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE plants(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)',
        );
      },
      version: 1,
    );
    loadPlants();
  }

  Future<void> loadPlants() async {
    if (db != null) {
      final List<Map<String, dynamic>> maps = await db!.query('plants');
      setState(() {
        plants = maps;
      });
    }
  }

  Future<void> addPlant() async {
    if (_controller.text.isNotEmpty && db != null) {
      await db!.insert('plants', {'name': _controller.text});
      _controller.clear();
      loadPlants();
    }
  }

  Future<void> deletePlant(int id) async {
    if (db != null) {
      await db!.delete('plants', where: 'id = ?', whereArgs: [id]);
      loadPlants();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    db?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Especies de Plantas'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de la especie',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: addPlant,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16.0),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: plants.isEmpty
                ? const Center(child: Text('No hay especies guardadas.'))
                : ListView.builder(
                    itemCount: plants.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ListTile(
                          title: Text(plants[index]['name']),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deletePlant(plants[index]['id']),
                          ),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}
