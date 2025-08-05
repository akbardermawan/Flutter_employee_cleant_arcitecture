// >> flutter pub get
// >> dart run build_runner build --delete-conflicting-outputs
// >> flutter test --machine > tests.output

// INI KALAU MAU TEST SEMUA FOLDER YG ADA DI TEST
// >> flutter test --coverage

// INI KALAU MAU TEST SPESIFIK FOLDER YG ADA DI TEST
// >> flutter test test/profile --coverage

// GENERATE HTML
// >> genhtml coverage/lcov.info -o coverage/html --legend -t "Clean Architecture by Kuldii Project" --function-coverage

// OPEN HTML
// >> open coverage/html/index.html

// REMOVE
// >> lcov --remove coverage/lcov.info "lib/core/error/*" "lib/features/profile/data/models/*" -o coverage/lcov.info

// MOCK -> ProfileRemoteDataSource

import 'package:flutter_application_clean_arcitecture/core/error/exception.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/datasources/employee_remote_datasource.dart';
import 'package:flutter_application_clean_arcitecture/features/employee/data/models/employee_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'dart:convert';

import './employee_remote_datasource_test.mocks.dart';

//Generic Abstrac class
@GenerateNiceMocks([
  MockSpec<EmployeeRemoteDatasource>(),
  MockSpec<http.Client>(),
])
void main() {
  // ✅ Buat mock instance
  final remoteDataSource = MockEmployeeRemoteDatasource();

  MockClient mockClient = MockClient();
  final remoteDataSourceImpl = EmployeeRemoteDatasourceImpl(client: mockClient);

  const String id = "1";
  // Data palsu dalam bentuk Map<String, dynamic>
  final fakeEmployeeJson = {
    "id": "$id",
    "name": "John Doe",
    "email": "john.doe@example.com",
    "address": "123 Street",
  };
  // ✅ Data palsu Employe
  final fakeEmployeeModel = EmployeeModel.fromJson(fakeEmployeeJson);

  // ✅ Data list JSON palsu
  final fakeListEmployeeJson = [
    {
      "id": "1",
      "name": "John Doe",
      "email": "john.doe@example.com",
      "address": "123 Street",
    },
    {
      "id": "2",
      "name": "Jane Smith",
      "email": "jane.smith@example.com",
      "address": "456 Avenue",
    },
  ];

  // ✅ Data palsu List<EmployeeModel>
  final fakeListEmployeeModel = EmployeeModel.fromJsonList(
    fakeListEmployeeJson,
  );

  final uriGetAllEmployee = Uri.parse("http://localhost:3000/api/employee");
  final uriGetEmployee = Uri.parse("http://localhost:3000/api/employee/$id");

  //abstrac class
  group("Employee Remote Datasource", () {
    //get Employe
    group("getEmploye", () {
      test("Berhasil", () async {
        // ✅ Stub: ketika fungsi dipanggil, kembalikan data palsu
        when(
          remoteDataSource.getEmployee(id),
        ).thenAnswer((_) async => fakeEmployeeModel);
        try {
          var response = await remoteDataSource.getEmployee(id);
          print(response.toJson());
          //TES UNTUK KEBERHASILAN
          expect(response, fakeEmployeeModel);
        } catch (e) {
          //TIDAK MUNGKIN TERJADI
          print(e);
          fail("TIDAK MUNGKIN TERJADI");
        }
      });

      test("Gagal", () async {
        // Arrange
        when(
          remoteDataSource.getEmployee(id),
        ).thenThrow(GeneralException(message: 'Gagal ambil data'));

        // Act & Assert
        try {
          await remoteDataSource.getEmployee(id);
          fail("TIDAK MUNGKIN TERJADI");
        } catch (e) {
          expect(e, isA<GeneralException>());
          expect((e as GeneralException).message, equals('Gagal ambil data'));
        }
      });
    });
    //getAllEmployee
    group("getAllEmployee", () {
      test("Berhasil", () async {
        when(
          remoteDataSource.getAllEmployee(),
        ).thenAnswer((_) async => fakeListEmployeeModel);
        try {
          var response = await remoteDataSource.getAllEmployee();
          // Debug print (opsional)
          for (var emp in response) {
            print(emp.toJson());
          }
          // Assert
          expect(response, isA<List<EmployeeModel>>());
          expect(response.length, greaterThan(0));
          expect(response.first.id, equals(fakeEmployeeModel.id));
        } catch (e) {
          //TIDAK MUNGKIN TERJADI
          print(e);
          fail("TIDAK MUNGKIN TERJADI");
        }
      });

      test("Gagal", () async {
        // Arrange
        when(
          remoteDataSource.getAllEmployee(),
        ).thenThrow(GeneralException(message: 'Gagal ambil data'));

        // Act & Assert
        try {
          await remoteDataSource.getAllEmployee();
          fail("TIDAK MUNGKIN TERJADI");
        } catch (e) {
          expect(e, isA<GeneralException>());
          expect((e as GeneralException).message, equals('Gagal ambil data'));
        }
      });
    });
  });
  //grup Implementation
  group("Employee Remote Data Impl", () {
    group("getEmployeImpl", () {
      test("Berhasil", () async {
        // ✅ Stub: ketika fungsi dipanggil, kembalikan data palsu
        when(mockClient.get(uriGetEmployee)).thenAnswer(
          (_) async => http.Response(jsonEncode(fakeEmployeeJson), 200),
        );
        try {
          var response = await remoteDataSourceImpl.getEmployee(id);
          print(response.toJson());
          //TES UNTUK KEBERHASILAN
          expect(response.toJson(), equals(fakeEmployeeModel.toJson()));
        } catch (e) {
          //TIDAK MUNGKIN TERJADI
          print(e);
          fail("TIDAK MUNGKIN TERJADI");
        }
      });
      test('GAGAL (404)', () async {
        // Stub -> kondisi untuk kita palsukan
        // Proses stubbing
        when(
          mockClient.get(uriGetEmployee),
        ).thenAnswer((_) async => http.Response(jsonEncode({}), 404));

        try {
          await remoteDataSourceImpl.getEmployee(id);
          // TIDAK MUNGKIN TERJADI ERROR
          fail("TIDAK MUNGKIN TERJADI");
        } on EmptyException catch (e) {
          // TESTING UNTUK KEGAGALAN 404
          expect(e, isA<EmptyException>());
        } catch (e) {
          fail("TIDAK MUNGKIN TERJADI");
        }
      });
      test('GAGAL (500)', () async {
        // Stub -> kondisi untuk kita palsukan
        // Proses stubbing
        when(
          mockClient.get(uriGetEmployee),
        ).thenAnswer((_) async => http.Response(jsonEncode({}), 500));

        try {
          await remoteDataSourceImpl.getEmployee(id);
          // TIDAK MUNGKIN TERJADI ERROR
          fail("TIDAK MUNGKIN TERJADI");
        } on EmptyException catch (e) {
          fail("TIDAK MUNGKIN TERJADI");
        } catch (e) {
          // TESTING UNTUK KEGAGALAN 500
          expect(e, isA<Exception>());
        }
      });
    });
    //Implementation
    //getAllEmployee
    group("getAllEmployeImpl", () {
      test("Berhasil 200", () async {
        // ✅ Stub: ketika fungsi dipanggil, kembalikan data palsu
        when(mockClient.get(uriGetAllEmployee)).thenAnswer(
          (_) async => http.Response(jsonEncode(fakeListEmployeeJson), 200),
        );
        try {
          var response = await remoteDataSourceImpl.getAllEmployee();
          //TES UNTUK KEBERHASILAN
          expect(response, equals(isA<List<EmployeeModel>>()));
        } catch (e) {
          //TIDAK MUNGKIN TERJADI
          print(e);
          fail("TIDAK MUNGKIN TERJADI");
        }
      });

      test('GAGAL (404)', () async {
        when(
          mockClient.get(uriGetAllEmployee),
        ).thenAnswer((_) async => http.Response(jsonEncode({}), 404));
        try {
          await remoteDataSourceImpl.getAllEmployee();
          // TIDAK MUNGKIN TERJADI ERROR
          fail("TIDAK MUNGKIN TERJADI");
        } on EmptyException catch (e) {
          // TESTING UNTUK KEGAGALAN 404
          expect(e, isA<EmptyException>());
        } catch (e) {
          fail("TIDAK MUNGKIN TERJADI");
        }
      });

      test('GAGAL (500)', () async {
        when(
          mockClient.get(uriGetAllEmployee),
        ).thenAnswer((_) async => http.Response(jsonEncode({}), 500));
        try {
          await remoteDataSourceImpl.getAllEmployee();
          // TIDAK MUNGKIN TERJADI ERROR
          fail("TIDAK MUNGKIN TERJADI");
        } on EmptyException catch (e) {
          fail("TIDAK MUNGKIN TERJADI");
        } catch (e) {
          // TESTING UNTUK KEGAGALAN 500
          expect(e, isA<Exception>());
        }
      });
    });
  });
}
