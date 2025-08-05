// domain/usecases/delete_note.dart
import '../repositories/note_repository.dart';

class DeleteNote {
  final NoteRepository repository;
  DeleteNote(this.repository);

  Future<void> call(int id) => repository.deleteNote(id);
}
