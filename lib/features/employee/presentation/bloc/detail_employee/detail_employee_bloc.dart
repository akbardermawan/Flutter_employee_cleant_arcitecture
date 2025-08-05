import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/usecases/get_employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_event.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/presentation/bloc/detail_employee/detail_employee_state.dart';

class DetailEmployeeBloc
    extends Bloc<DetailEmployeeEvent, DetailEmployeeState> {
  final GetEmployee getEmployee;

  DetailEmployeeBloc({required this.getEmployee})
    : super(DetailEmployeeStateEmpty()) {
    on<DetailEmployeeRequested>((event, emit) async {
      emit(DetailEmployeeStateLoading());

      final result = await getEmployee.execute(event.id);
      result.fold(
        (failure) =>
            emit(const DetailEmployeeStateError("Cannot get employee")),
        (employee) => emit(DetailEmployeeStateLoaded(employee)),
      );
    });
  }
}
