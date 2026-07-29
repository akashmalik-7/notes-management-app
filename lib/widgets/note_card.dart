import 'package:flutter/material.dart';

import '../models/note_model.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;

  final VoidCallback onEdit;

  final VoidCallback onDelete;

  const NoteCard({
    super.key,

    required this.note,

    required this.onEdit,

    required this.onDelete,
  });

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: Text(
                    note.title,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 20,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,

                    vertical: 5,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    formatDate(note.createdAt),

                    style: const TextStyle(fontSize: 12, color: Colors.indigo),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Description
            Text(
              note.description,

              maxLines: 3,

              overflow: TextOverflow.ellipsis,

              style: const TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 15),

            // Bottom Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: IconButton(
                    onPressed: onEdit,

                    icon: const Icon(Icons.edit, color: Colors.blue),
                  ),
                ),

                const SizedBox(width: 10),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: IconButton(
                    onPressed: onDelete,

                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
