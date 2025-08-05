import 'dart:convert';

import 'package:flutter_application_clean_arcitecture/core/error/exception.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/models/employee_model.dart';
import 'package:http/http.dart' as http;

abstract class EmployeeRemoteDatasource {
  Future<List<EmployeeModel>> getAllEmployee();
  Future<EmployeeModel> getEmployee(String id);
}

class EmployeeRemoteDatasourceImpl implements EmployeeRemoteDatasource {
  final http.Client client;

  EmployeeRemoteDatasourceImpl({required this.client});

  @override
  Future<List<EmployeeModel>> getAllEmployee() async {
    try {
      final uri = Uri.parse("http://localhost:3000/api/employee");
      final response = await client.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> dataBody = jsonDecode(response.body);

        return dataBody
            .map((item) => EmployeeModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 404) {
        // Tangani secara eksplisit jika data tidak ditemukan
        throw EmptyException(
          message: "Data Tidak ditemukan",
        ); // ✅ lempar EmptyException
      } else {
        // Tangani error lain (misal 500, 403, dll.)
        throw ServerException(
          message: 'Gagal memuat data (status: ${response.statusCode})',
        );
      }
    } on EmptyException {
      rethrow; // ✅ biarkan exception asli terus naik
    } on ServerException {
      rethrow;
    } catch (e) {
      // Tambahkan log atau kirim error ke sistem pelaporan
      throw Exception('Terjadi kesalahan saat mengambil data: $e');
    }
  }

  @override
  Future<EmployeeModel> getEmployee(String id) async {
    try {
      final uri = Uri.parse("http://localhost:3000/api/employee/$id");
      final response = await client.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> dataBody = jsonDecode(response.body);
        return EmployeeModel.fromJson(dataBody);
      } else if (response.statusCode == 404) {
        // Tangani secara eksplisit jika data tidak ditemukan
        throw EmptyException(
          message: "Data Tidak ditemukan",
        ); // ✅ lempar EmptyException
      } else {
        // Tangani error lain (misal 500, 403, dll.)
        throw ServerException(
          message: 'Gagal memuat data (status: ${response.statusCode})',
        );
      }
    } on EmptyException {
      rethrow; // ✅ biarkan exception asli terus naik
    } on ServerException {
      rethrow;
    } catch (e) {
      // Tambahkan log atau kirim error ke sistem pelaporan
      throw Exception('Terjadi kesalahan saat mengambil data: $e');
    }
  }
}
