// presentation/bloc/note_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_notes.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/update_note.dart';
import '../../domain/usecases/delete_note.dart';
import 'note_event.dart';
import 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;

  NoteBloc({
    required this.getNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
  }) : super(NoteInitial()) {
    on<LoadNotes>((event, emit) async {
      emit(NoteLoading());
      try {
        final notes = await getNotes();
        emit(NoteLoaded(notes));
      } catch (e) {
        emit(NoteError("Failed to load notes"));
      }
    });

    on<AddNoteEvent>((event, emit) async {
      await addNote(event.note);
      add(LoadNotes());
    });

    on<UpdateNoteEvent>((event, emit) async {
      await updateNote(event.note);
      add(LoadNotes());
    });

    on<DeleteNoteEvent>((event, emit) async {
      await deleteNote(event.id);
      add(LoadNotes());
    });
  }
}
