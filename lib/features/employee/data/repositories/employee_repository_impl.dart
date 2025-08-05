import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/datasources/employee_local_datasource.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/datasources/employee_remote_datasource.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/models/employee_model.dart';
import 'package:hive/hive.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDatasource employeeRemoteDatasource;
  final EmployeeLocalDatasource employeeLocalDatasource;
  final Box box;

  EmployeeRepositoryImpl({
    required this.employeeRemoteDatasource,
    required this.employeeLocalDatasource,
    required this.box,
  });

  @override
  Future<Either<Failure, List<Employee>>> getAllEmployee() async {
    try {
      // Cek koneksi internet
      final connectivityResult = await Connectivity().checkConnectivity();

      List<EmployeeModel> result;

      if (connectivityResult.contains(ConnectivityResult.none)) {
        // Tidak ada koneksi internet → ambil dari local
        result = await employeeLocalDatasource.getAllEmployee();
      } else {
        // Ada koneksi internet → ambil dari remote
        result = await employeeRemoteDatasource.getAllEmployee();

        // Simpan data hasil fetch ke local
        box.put("getAllEmployee", result);
      }

      // Return hasil dengan cast ke List<Employee> jika diperlukan
      return right(result.map((e) => e as Employee).toList());
    } catch (e) {
      // Tangani error umum
      return left(Failure());
    }
  }

  @override
  Future<Either<Failure, Employee>> getEmployee(String id) async {
    try {
      // Cek koneksi internet
      final connectivityResult = await Connectivity().checkConnectivity();

      EmployeeModel result;
      if (connectivityResult.contains(ConnectivityResult.none)) {
        //no internett Access
        result = await employeeLocalDatasource.getEmployee(id);
      } else {
        // internet acces
        result = await employeeRemoteDatasource.getEmployee(id);

        box.put("getEmployee", result);
      }
      return right(result);
    } catch (e) {
      // Tangani error umum
      return left(Failure());
    }
  }
}
