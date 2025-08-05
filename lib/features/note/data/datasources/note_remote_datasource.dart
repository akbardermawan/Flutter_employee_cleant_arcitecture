// data/datasources/note_local_datasource.dart
import '../models/note_model.dart';

class NoteLocalDataSource {
  final List<NoteModel> _storage = [];

  Future<List<NoteModel>> getNotes() async => _storage;

  Future<void> addNote(NoteModel note) async => _storage.add(note);

  Future<void> updateNote(NoteModel note) async {
    final index = _storage.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _storage[index] = note;
    }
  }

  Future<void> deleteNote(int id) async {
    _storage.removeWhere((n) => n.id == id);
  }
}
