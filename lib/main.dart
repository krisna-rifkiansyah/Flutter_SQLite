import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'note_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NotePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NotePage extends StatefulWidget {
  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await DBHelper.instance.getAllNotes();
    setState(() {});
  }

  Future<void> addNote() async {
    final note = Note(
      title: titleController.text,
      content: contentController.text,
    );
    await DBHelper.instance.insert(note);
    titleController.clear();
    contentController.clear();
    loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await DBHelper.instance.delete(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter SQLite Demo")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Judul"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: contentController,
              decoration: const InputDecoration(labelText: "Isi"),
            ),
          ),
          ElevatedButton(
            onPressed: addNote,
            child: const Text("Simpan"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(notes[index].title),
                  subtitle: Text(notes[index].content),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => deleteNote(notes[index].id!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}