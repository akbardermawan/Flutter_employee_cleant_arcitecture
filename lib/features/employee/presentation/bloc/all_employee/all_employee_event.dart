import 'package:equatable/equatable.dart';

abstract class AllEmployeeEvent extends Equatable {
  const AllEmployeeEvent();

  @override
  List<Object?> get props => [];
}

class AllEmployeeRequested extends AllEmployeeEvent {
  const AllEmployeeRequested();
}
