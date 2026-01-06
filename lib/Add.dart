import 'package:flutter/material.dart';
import 'package:game_review/database/note_database.dart';
import 'package:game_review/database/note.dart';

class Add extends StatelessWidget {
  Add({super.key});

  final TextEditingController _controller = TextEditingController();
  final NoteDatabase _noteDatabase = NoteDatabase();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "Create a New Note",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: "Enter your note here...",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            maxLines: 5,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              // Get the text from the controller
              String noteContent = _controller.text.trim();

              // Check if the note is not empty
              if (noteContent.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please enter a note before saving!"),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              try {
                Note newNote = Note(
                  content: noteContent,
                );

                await _noteDatabase.createNote(newNote);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Note saved successfully!"),
                      backgroundColor: Colors.green,
                    ),
                  );
                }

                _controller.clear();
              } catch (e) {
                // Show error message if something goes wrong
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Error saving note: $e"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text("Save Note"),
          ),
        ],
      ),
    );
  }
}