import 'package:flutter/material.dart';

void main() {
  runApp(MyNotesApp());
}

class MyNotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyNotes',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: NotesHomePage(),
    );
  }
}

class NotesHomePage extends StatefulWidget {
  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage> {
  List<Map<String, String>> notes = [];

  void addNote() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NotePage(),
      ),
    ).then((result) {
      if (result != null) {
        setState(() {
          notes.add(result);
        });
      }
    });
  }

  void editNote(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NotePage(
          note: notes[index],
        ),
      ),
    ).then((result) {
      if (result != null) {
        setState(() {
          if (result['delete'] == 'true') {
            notes.removeAt(index);
          } else {
            notes[index] = result;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MyNotes'),
        backgroundColor: Colors.blue,
      ),
      body: notes.isEmpty
          ? Center(child: Text('No notes yet. Add your first note!'))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(notes[index]['title']!),
                  subtitle: Text(notes[index]['content']!),
                  onTap: () => editNote(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNote,
        child: Icon(Icons.add),
      ),
    );
  }
}

class NotePage extends StatefulWidget {
  final Map<String, String>? note;

  NotePage({this.note});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(
      text: widget.note?['title'] ?? '',
    );
    contentController = TextEditingController(
      text: widget.note?['content'] ?? '',
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Add Note' : 'Edit Note'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Note Title'),
            ),
            SizedBox(height: 20),
            TextField(
              controller: contentController,
              decoration: InputDecoration(labelText: 'Note Content'),
              maxLines: 5,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  Navigator.pop(context, {
                    'title': titleController.text,
                    'content': contentController.text,
                  });
                }
              },
              child: Text('Save Note'),
            ),
            if (widget.note != null)
              TextButton(
                onPressed: () {
                  Navigator.pop(context, {'delete': 'true'});
                },
                child: Text('Delete Note'),
              ),
          ],
        ),
      ),
    );
  }
}
