import 'package:equatable/equatable.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';

abstract class DetailEmployeeState extends Equatable {
  const DetailEmployeeState();

  @override
  List<Object?> get props => [];
}

class DetailEmployeeStateEmpty extends DetailEmployeeState {}

class DetailEmployeeStateLoading extends DetailEmployeeState {}

class DetailEmployeeStateError extends DetailEmployeeState {
  final String message;

  const DetailEmployeeStateError(this.message);

  @override
  List<Object?> get props => [message];
}

class DetailEmployeeStateLoaded extends DetailEmployeeState {
  final Employee employee;

  const DetailEmployeeStateLoaded(this.employee);

  @override
  List<Object?> get props => [employee];
}
