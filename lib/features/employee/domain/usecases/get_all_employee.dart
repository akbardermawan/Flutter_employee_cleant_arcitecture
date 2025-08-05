import 'package:dartz/dartz.dart';
import 'package:flutter_application_clean_arcitecture/core/error/failure.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/repositories/employee_repository.dart';

class GetAllEmployee {
  final EmployeeRepository repository;
  GetAllEmployee(this.repository);

  Future<Either<Failure, List<Employee>>> execute() async {
    return await repository.getAllEmployee();
  }
}
