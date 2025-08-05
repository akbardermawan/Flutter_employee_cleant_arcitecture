import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:flutter_application_clean_arcitecture/features/note/domain/entities/note.dart';
import 'package:flutter_application_clean_arcitecture/features/note/domain/usecases/add_note.dart';
import 'package:flutter_application_clean_arcitecture/features/note/domain/usecases/delete_note.dart';
import 'package:flutter_application_clean_arcitecture/features/note/domain/usecases/get_notes.dart';
import 'package:flutter_application_clean_arcitecture/features/note/domain/usecases/update_note.dart';
import 'package:flutter_application_clean_arcitecture/features/note/presentation/bloc/note_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/note/presentation/bloc/note_event.dart';
import 'package:flutter_application_clean_arcitecture/features/note/presentation/bloc/note_state.dart';

// 🔹 Mocking usecases
class MockGetNotes extends Mock implements GetNotes {}

class MockAddNote extends Mock implements AddNote {}

class MockUpdateNote extends Mock implements UpdateNote {}

class MockDeleteNote extends Mock implements DeleteNote {}

void main() {
  late NoteBloc bloc;
  late MockGetNotes mockGetNotes;
  late MockAddNote mockAddNote;
  late MockUpdateNote mockUpdateNote;
  late MockDeleteNote mockDeleteNote;

  final testNote = Note(id: 1, title: 'Test', content: 'This is a test');

  setUp(() {
    mockGetNotes = MockGetNotes();
    mockAddNote = MockAddNote();
    mockUpdateNote = MockUpdateNote();
    mockDeleteNote = MockDeleteNote();

    bloc = NoteBloc(
      getNotes: mockGetNotes,
      addNote: mockAddNote,
      updateNote: mockUpdateNote,
      deleteNote: mockDeleteNote,
    );
  });

  test('Initial state should be NoteInitial', () {
    expect(bloc.state, isA<NoteInitial>());
  });

  blocTest<NoteBloc, NoteState>(
    'emits [NoteLoading, NoteLoaded] when LoadNotes is added',
    build: () {
      when(() => mockGetNotes()).thenAnswer((_) async => [testNote]);
      return bloc;
    },
    act: (bloc) => bloc.add(LoadNotes()),
    expect: () => [
      isA<NoteLoading>(),
      isA<NoteLoaded>().having((s) => s.notes.length, 'notes.length', 1),
    ],
    verify: (_) {
      verify(() => mockGetNotes()).called(1);
    },
  );

  blocTest<NoteBloc, NoteState>(
    'calls AddNote and then reloads notes',
    build: () {
      when(() => mockAddNote(testNote)).thenAnswer((_) async {});
      when(() => mockGetNotes()).thenAnswer((_) async => [testNote]);
      return bloc;
    },
    act: (bloc) => bloc.add(AddNoteEvent(testNote)),
    expect: () => [
      isA<NoteLoading>(),
      isA<NoteLoaded>().having((s) => s.notes.first.title, 'title', 'Test'),
    ],
    verify: (_) {
      verify(() => mockAddNote(testNote)).called(1);
      verify(() => mockGetNotes()).called(1);
    },
  );

  blocTest<NoteBloc, NoteState>(
    'calls DeleteNote and reloads notes',
    build: () {
      when(() => mockDeleteNote(1)).thenAnswer((_) async {});
      when(() => mockGetNotes()).thenAnswer((_) async => []);
      return bloc;
    },
    act: (bloc) => bloc.add(DeleteNoteEvent(1)),
    expect: () => [
      isA<NoteLoading>(),
      isA<NoteLoaded>().having((s) => s.notes.isEmpty, 'notes.isEmpty', true),
    ],
    verify: (_) {
      verify(() => mockDeleteNote(1)).called(1);
      verify(() => mockGetNotes()).called(1);
    },
  );
}
