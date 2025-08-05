// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/note/domain/repositories/note_repository.dart';
import 'package:flutter_application_clean_arcitecture/injection.dart';
import 'package:flutter_application_clean_arcitecture/observer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/routes/router.dart'; // ✅ Ganti ke router yang baru
import 'features/note/data/datasources/note_local_datasource.dart';
import 'features/note/data/repositories/note_repository_impl.dart';
import 'features/note/domain/usecases/add_note.dart';
import 'features/note/domain/usecases/delete_note.dart';
import 'features/note/domain/usecases/get_notes.dart';
import 'features/note/domain/usecases/update_note.dart';
import 'features/note/presentation/bloc/note_bloc.dart';

void main() async {
  // Initialize hive flutter
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  //Injection Depedenti
  await init();

  //Inisialisasi Observer
  Bloc.observer = AppObserver();

  // Inisialisasi layer data & repositori
  final dataSource = NoteLocalDataSource();
  final NoteRepository repository = NoteRepositoryImpl(dataSource);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final NoteRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => NoteBloc(
            getNotes: GetNotes(repository),
            addNote: AddNote(repository),
            updateNote: UpdateNote(repository),
            deleteNote: DeleteNote(repository),
          ),
        ),

        BlocProvider(create: (_) => appInjection<AllEmployeeBloc>()),
        BlocProvider(create: (_) => appInjection<DetailEmployeeBloc>()),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter().router,
        title: 'Clean Architecture App',
        theme: ThemeData(primarySwatch: Colors.blue),
      ),
    );
  }
}
