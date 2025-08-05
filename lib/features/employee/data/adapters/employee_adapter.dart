import 'package:flutter_application_clean_arcitecture/features/employee/domain/entities/employee.dart';
import 'package:hive/hive.dart';

class EmployeeAdapter extends TypeAdapter<Employee> {
  @override
  final int typeId = 0; // Harus unik

  @override
  Employee read(BinaryReader reader) {
    return Employee(
      id: reader.readString(),
      name: reader.readString(),
      email: reader.readString(),
      address: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, Employee obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.email);
    writer.writeString(obj.address);
  }
}
