// data/repositories/note_repository_impl.dart
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_local_datasource.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource dataSource;

  NoteRepositoryImpl(this.dataSource);

  @override
  Future<void> addNote(Note note) {
    return dataSource.addNote(
      NoteModel(id: note.id, title: note.title, content: note.content),
    );
  }

  @override
  Future<void> deleteNote(int id) {
    return dataSource.deleteNote(id);
  }

  @override
  Future<List<Note>> getNotes() async {
    return await dataSource.getNotes();
  }

  @override
  Future<void> updateNote(Note note) {
    return dataSource.updateNote(
      NoteModel(id: note.id, title: note.title, content: note.content),
    );
  }
}
