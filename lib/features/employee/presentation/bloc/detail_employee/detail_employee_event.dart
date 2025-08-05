import 'package:equatable/equatable.dart';

abstract class DetailEmployeeEvent extends Equatable {
  const DetailEmployeeEvent();

  @override
  List<Object?> get props => [];
}

class DetailEmployeeRequested extends DetailEmployeeEvent {
  final String id;

  const DetailEmployeeRequested(this.id);

  @override
  List<Object?> get props => [id];
}
