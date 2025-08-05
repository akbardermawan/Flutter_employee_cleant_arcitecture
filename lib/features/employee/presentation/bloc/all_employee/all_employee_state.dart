import 'package:equatable/equatable.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';

abstract class AllEmployeeState extends Equatable {
  const AllEmployeeState();

  @override
  List<Object> get props => [];
}

class AllEmployeeEmpty extends AllEmployeeState {}

class AllEmployeeLoading extends AllEmployeeState {}

class AllEmployeeError extends AllEmployeeState {
  final String message;

  const AllEmployeeError(this.message);

  @override
  List<Object> get props => [message];
}

class AllEmployeeLoaded extends AllEmployeeState {
  final List<Employee> allEmployee;

  const AllEmployeeLoaded(this.allEmployee);

  @override
  List<Object> get props => [allEmployee];
}
