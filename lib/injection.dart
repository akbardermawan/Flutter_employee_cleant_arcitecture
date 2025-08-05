import 'package:flutter_application_clean_arcitecture/features/employee/data/adapters/employee_adapter.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/adapters/employee_model_adapter.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/datasources/employee_local_datasource.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/datasources/employee_remote_datasource.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/repositories/employee_repository_impl.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/repositories/employee_repository.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/usecases/get_all_employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/usecases/get_employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

var appInjection = GetIt.instance;

Future<void> init() async {
  //genereal Depenesi
  //Hive
  //Adapter
  Hive.registerAdapter(EmployeeAdapter());
  //Model Adapter
  Hive.registerAdapter(EmployeeModelAdapter());

  var box = await Hive.openBox("employee_box");
  appInjection.registerSingleton<Box>(box);

  //HTTP
  appInjection.registerSingleton<http.Client>(http.Client());

  //Featrue - Employee

  //BLOC
  //Bloc AllEmployee
  appInjection.registerFactory(
    () => AllEmployeeBloc(getAllEmployee: appInjection()),
  );
  //Bloc Employee
  appInjection.registerFactory(
    () => DetailEmployeeBloc(getEmployee: appInjection()),
  );

  //USECASE
  appInjection.registerLazySingleton(() => GetAllEmployee(appInjection()));
  appInjection.registerLazySingleton(() => GetEmployee(appInjection()));

  //REPOSITORY - Data
  appInjection.registerLazySingleton<EmployeeRepository>(
    () => EmployeeRepositoryImpl(
      employeeRemoteDatasource: appInjection(),
      employeeLocalDatasource: appInjection(),
      box: box,
    ),
  );

  //DATA SOURCE - Implemtation
  appInjection.registerLazySingleton<EmployeeLocalDatasource>(
    () => EmployeeLocalDatasourceImpl(box: appInjection()),
  );

  appInjection.registerLazySingleton<EmployeeRemoteDatasource>(
    () => EmployeeRemoteDatasourceImpl(client: appInjection()),
  );
}
