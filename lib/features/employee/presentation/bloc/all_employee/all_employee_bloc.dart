import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/usecases/get_all_employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_event.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/all_employee/all_employee_state.dart';

class AllEmployeeBloc extends Bloc<AllEmployeeEvent, AllEmployeeState> {
  final GetAllEmployee getAllEmployee;

  AllEmployeeBloc({required this.getAllEmployee}) : super(AllEmployeeEmpty()) {
    on<AllEmployeeRequested>((event, emit) async {
      emit(AllEmployeeLoading());
      final result = await getAllEmployee.execute();
      result.fold(
        (failure) => emit(const AllEmployeeError("Cannot get all employees")),
        (employeeList) => emit(AllEmployeeLoaded(employeeList)),
      );
    });
  }
}
