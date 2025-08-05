import 'package:hive/hive.dart';

import '../models/employee_model.dart';

abstract class EmployeeLocalDatasource {
  Future<List<EmployeeModel>> getAllEmployee();
  Future<EmployeeModel> getEmployee(String id);
}

class EmployeeLocalDatasourceImpl implements EmployeeLocalDatasource {
  final Box box;

  EmployeeLocalDatasourceImpl({required this.box});

  @override
  Future<List<EmployeeModel>> getAllEmployee() async {
    final data = box.get("getAllEmployee");

    if (data != null && data is List<EmployeeModel>) {
      return data;
    } else {
      return []; // atau throw Exception('Data tidak ditemukan');
    }
  }

  @override
  Future<EmployeeModel> getEmployee(String id) async {
    final employee = box.get("getEmployee_$id"); // key unik berdasarkan ID

    if (employee != null && employee is EmployeeModel) {
      return employee;
    } else {
      throw Exception('Employee dengan ID $id tidak ditemukan');
    }
  }
}
