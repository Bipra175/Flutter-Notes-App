import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NoteEditor extends StatefulWidget {
  final NoteModel? existingNote;

  const NoteEditor({super.key, this.existingNote});

  @override
  State<NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<NoteEditor> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.existingNote?.title ?? "");
    contentController = TextEditingController(text: widget.existingNote?.content ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          widget.existingNote == null ? "Add Note" : "Edit Note",
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.blueGrey.shade50,
                labelText: "Title",
                labelStyle: const TextStyle(color: Colors.black54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: contentController,
              maxLines: 20,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.blueGrey.shade50,
                labelText: "Content",
                labelStyle: const TextStyle(color: Colors.black54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.save,
          color: Colors.black,
          size: 32,
        ),
        onPressed: () {
          final note = NoteModel(
            title: titleController.text,
            content: contentController.text,
            createdAt: widget.existingNote?.createdAt ?? DateTime.now(),
          );

          Navigator.pop(context, note);
        },
      ),
    );
  }
}
