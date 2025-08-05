import 'package:dartz/dartz.dart';
import 'package:flutter_application_clean_arcitecture/core/error/failure.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/domain/repositories/employee_repository.dart';

class GetEmployee {
  final EmployeeRepository repository;
  GetEmployee(this.repository);

  Future<Either<Failure, Employee>> execute(String id) async {
    return await repository.getEmployee(id);
  }
}
