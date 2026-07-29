import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:notes_management_app/widgets/custom_button.dart';
import 'package:provider/provider.dart';

import '../../models/note_model.dart';
import '../../providers/note_provider.dart';

class EditNoteScreen extends StatefulWidget {
  final NoteModel note;

  const EditNoteScreen({super.key, required this.note});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late TextEditingController titleController;

  late TextEditingController descriptionController;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.note.title);

    descriptionController = TextEditingController(
      text: widget.note.description,
    );
  }

  Future<void> updateNote() async {
    setState(() {
      loading = true;
    });

    await Provider.of<NoteProvider>(
      context,
      listen: false,
    ).updateNote(widget.note.id, {
      "title": titleController.text.trim(),

      "description": descriptionController.text.trim(),

      "updatedAt": Timestamp.now(),
    });

    setState(() {
      loading = false;
    });

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Note")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: titleController,

              decoration: const InputDecoration(
                labelText: "Title",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descriptionController,

              maxLines: 5,

              decoration: const InputDecoration(
                labelText: "Description",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            CustomButton(
              text: "Update Note",

              loading: loading,

              onPressed: updateNote,
            ),
          ],
        ),
      ),
    );
  }
}
