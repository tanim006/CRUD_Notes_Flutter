import 'package:game_review/database/note.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NoteDatabase {
  final database = Supabase.instance.client.from('Notes');

  // Creating
  Future createNote(Note newNote) async {
    await database.insert(newNote.toMap());
  }
  // READ (STREAM)
  Stream<List<Note>> getNotesStream() {
    return Supabase.instance.client
        .from('Notes')
        .stream(primaryKey: ['id'])
        .map(
          (data) => data.map((noteMap) => Note.fromMap(noteMap)).toList(),
    );
  }

  // Updating
  Future updateNote(Note oldNote, String newContent) async {
    await database.update({'content' : newContent}).eq('id', oldNote.id!);
  }

  // delete
Future deleteNote(Note note) async{
    await database.delete().eq('id', note.id!);
}
}