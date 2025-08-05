//domain/repositories/employee_repository.dart
//menggunakan Etither agar bisa menggunakan 2 kembalian
import 'package:dartz/dartz.dart';

import 'package:flutter_application_clean_arcitecture/core/error/failure.dart';

import '../entities/employee.dart';

abstract class EmployeeRepository {
  Future<Either<Failure, List<Employee>>> getAllEmployee();
  Future<Either<Failure, Employee>> getEmployee(String id);
}
