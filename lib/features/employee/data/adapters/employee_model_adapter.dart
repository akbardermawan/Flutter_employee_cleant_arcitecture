import 'package:flutter_application_clean_arcitecture/features/employee/data/models/employee_model.dart';
import 'package:hive/hive.dart';

class EmployeeModelAdapter extends TypeAdapter<EmployeeModel> {
  @override
  final int typeId = 1;

  @override
  EmployeeModel read(BinaryReader reader) {
    return EmployeeModel(
      id: reader.readString(),
      name: reader.readString(),
      email: reader.readString(),
      address: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, EmployeeModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.email);
    writer.writeString(obj.address);
  }
}
